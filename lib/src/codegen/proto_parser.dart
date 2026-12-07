import 'proto_ast.dart';

/// A `.proto` file that the generator can not read
class ProtoSyntaxError implements Exception {
  ProtoSyntaxError(this.path, this.line, this.column, this.message);

  final String path;
  final int line;
  final int column;
  final String message;

  @override
  String toString() => '$path:$line:$column: $message';
}

enum _Kind { ident, number, string, symbol, end }

class _Token {
  _Token(this.kind, this.text, this.line, this.column);

  final _Kind kind;
  final String text;
  final int line;
  final int column;

  bool isSymbol(String s) => kind == _Kind.symbol && text == s;

  bool isWord(String s) => kind == _Kind.ident && text == s;
}

/// Splits a `.proto` text into tokens. Comments are skipped.
class _Lexer {
  _Lexer(this._path, this._text);

  final String _path;
  final String _text;
  int _i = 0;
  int _line = 1;
  int _lineStart = 0;

  List<_Token> tokens() {
    List<_Token> out = <_Token>[];
    while (true) {
      _skipSpace();
      int column = _i - _lineStart + 1;
      if (_i >= _text.length) {
        out.add(_Token(_Kind.end, '', _line, column));
        return out;
      }
      int c = _text.codeUnitAt(_i);
      int start = _i;
      if (_isLetter(c)) {
        while (_i < _text.length && _isWordChar(_text.codeUnitAt(_i))) {
          _i++;
        }
        out.add(_Token(_Kind.ident, _text.substring(start, _i), _line, column));
      } else if (_isDigit(c) ||
          (c == 0x2E &&
              _i + 1 < _text.length &&
              _isDigit(_text.codeUnitAt(_i + 1)))) {
        while (_i < _text.length && _isNumberChar(_text.codeUnitAt(_i))) {
          _i++;
        }
        out.add(
          _Token(_Kind.number, _text.substring(start, _i), _line, column),
        );
      } else if (c == 0x22 || c == 0x27) {
        out.add(_Token(_Kind.string, _string(c), _line, column));
      } else {
        _i++;
        out.add(_Token(_Kind.symbol, String.fromCharCode(c), _line, column));
      }
    }
  }

  void _skipSpace() {
    while (_i < _text.length) {
      int c = _text.codeUnitAt(_i);
      if (c == 0x0A) {
        _i++;
        _line++;
        _lineStart = _i;
      } else if (c == 0x20 || c == 0x09 || c == 0x0D || c == 0x0C) {
        _i++;
      } else if (c == 0x2F && _peek(1) == 0x2F) {
        while (_i < _text.length && _text.codeUnitAt(_i) != 0x0A) {
          _i++;
        }
      } else if (c == 0x2F && _peek(1) == 0x2A) {
        _i += 2;
        while (_i < _text.length &&
            !(_text.codeUnitAt(_i) == 0x2A && _peek(1) == 0x2F)) {
          if (_text.codeUnitAt(_i) == 0x0A) {
            _line++;
            _lineStart = _i + 1;
          }
          _i++;
        }
        if (_i >= _text.length) _fail('A comment has no end');
        _i += 2;
      } else {
        return;
      }
    }
  }

  int _peek(int ahead) =>
      _i + ahead < _text.length ? _text.codeUnitAt(_i + ahead) : -1;

  /// a quoted text, with its escapes
  String _string(int quote) {
    _i++;
    StringBuffer out = StringBuffer();
    while (true) {
      if (_i >= _text.length || _text.codeUnitAt(_i) == 0x0A) {
        _fail('A string has no end');
      }
      int c = _text.codeUnitAt(_i++);
      if (c == quote) return out.toString();
      if (c != 0x5C) {
        out.writeCharCode(c);
        continue;
      }
      if (_i >= _text.length) _fail('A string has no end');
      int e = _text.codeUnitAt(_i++);
      switch (e) {
        case 0x6E:
          out.writeCharCode(0x0A);
        case 0x74:
          out.writeCharCode(0x09);
        case 0x72:
          out.writeCharCode(0x0D);
        case 0x61:
          out.writeCharCode(0x07);
        case 0x62:
          out.writeCharCode(0x08);
        case 0x66:
          out.writeCharCode(0x0C);
        case 0x76:
          out.writeCharCode(0x0B);
        case 0x75 || 0x55:
          // \u and 4 hex digits, \U and 8
          int count = e == 0x75 ? 4 : 8;
          int v = 0;
          for (int n = 0; n < count; n++) {
            int d = _i < _text.length ? _hexValue(_text.codeUnitAt(_i)) : -1;
            if (d < 0) _fail('A \\u escape needs $count hex digits');
            v = v * 16 + d;
            _i++;
          }
          if (v > 0x10FFFF) _fail('A \\U escape is past U+10FFFF');
          out.writeCharCode(v);
        case 0x78 || 0x58:
          // \x and one or two hex digits
          int v = 0;
          int n = 0;
          while (n < 2 && _i < _text.length) {
            int d = _hexValue(_text.codeUnitAt(_i));
            if (d < 0) break;
            v = v * 16 + d;
            _i++;
            n++;
          }
          if (n == 0) _fail('A \\x escape needs a hex digit');
          out.writeCharCode(v);
        case >= 0x30 && <= 0x37:
          // \ and one to three octal digits
          int v = e - 0x30;
          for (int n = 1; n < 3 && _i < _text.length; n++) {
            int d = _text.codeUnitAt(_i);
            if (d < 0x30 || d > 0x37) break;
            v = v * 8 + d - 0x30;
            _i++;
          }
          out.writeCharCode(v);
        default:
          out.writeCharCode(e);
      }
    }
  }

  Never _fail(String message) {
    throw ProtoSyntaxError(_path, _line, _i - _lineStart + 1, message);
  }

  static bool _isLetter(int c) =>
      (c >= 0x41 && c <= 0x5A) || (c >= 0x61 && c <= 0x7A) || c == 0x5F;

  static bool _isDigit(int c) => c >= 0x30 && c <= 0x39;

  static int _hexValue(int c) {
    if (_isDigit(c)) return c - 0x30;
    if (c >= 0x61 && c <= 0x66) return c - 0x61 + 10;
    if (c >= 0x41 && c <= 0x46) return c - 0x41 + 10;
    return -1;
  }

  static bool _isWordChar(int c) => _isLetter(c) || _isDigit(c);

  /// digits, hex letters, `x`, `.`, and an exponent with its sign
  static bool _isNumberChar(int c) =>
      _isWordChar(c) || c == 0x2E || c == 0x2B || c == 0x2D;
}

/// Reads one `.proto` file (proto3, and the proto2 that services use).
class ProtoParser {
  ProtoParser(this._path, String text) : _tokens = _Lexer(_path, text).tokens();

  final String _path;
  final List<_Token> _tokens;
  int _at = 0;

  static const Set<String> mapKeyTypes = <String>{
    'int32',
    'int64',
    'uint32',
    'uint64',
    'sint32',
    'sint64',
    'fixed32',
    'fixed64',
    'sfixed32',
    'sfixed64',
    'bool',
    'string',
  };

  ProtoFile parse() {
    ProtoFile file = ProtoFile(_path);
    while (true) {
      _Token t = _peek;
      if (t.kind == _Kind.end) break;
      if (t.isSymbol(';')) {
        _next();
      } else if (t.isWord('syntax')) {
        _next();
        _symbol('=');
        file.syntax = _stringValue();
        _symbol(';');
        if (file.syntax != 'proto3' && file.syntax != 'proto2') {
          _fail(t, 'Unknown syntax "${file.syntax}"');
        }
      } else if (t.isWord('edition')) {
        _fail(t, 'Editions are not supported yet: use syntax = "proto3"');
      } else if (t.isWord('package')) {
        _next();
        file.package = _fullIdent();
        _symbol(';');
      } else if (t.isWord('import')) {
        _next();
        if (_peek.isWord('public') || _peek.isWord('weak')) _next();
        file.imports.add(_stringValue());
        _symbol(';');
      } else if (t.isWord('option')) {
        _skipOption();
      } else if (t.isWord('message')) {
        file.messages.add(_message(_prefix(file.package)));
      } else if (t.isWord('enum')) {
        file.enums.add(_enum(_prefix(file.package)));
      } else if (t.isWord('service')) {
        file.services.add(_service(_prefix(file.package)));
      } else if (t.isWord('extend')) {
        _next();
        _fullIdent();
        _skipBlock();
      } else {
        _fail(t, 'Unexpected "${t.text}"');
      }
    }
    return file;
  }

  static String _prefix(String scope) => scope.isEmpty ? '' : '$scope.';

  ProtoMessage _message(String prefix) {
    _word('message');
    String name = _ident();
    ProtoMessage m = ProtoMessage(name, '$prefix$name');
    _symbol('{');
    while (!_peek.isSymbol('}')) {
      _messageItem(m, null);
    }
    _symbol('}');
    return m;
  }

  /// one item in a message body, or in a oneof when [oneof] is set
  void _messageItem(ProtoMessage m, ProtoOneof? oneof) {
    _Token t = _peek;
    if (t.kind == _Kind.end) _fail(t, 'The message has no end');
    if (t.isSymbol(';')) {
      _next();
    } else if (t.isWord('option')) {
      _skipOption();
    } else if (oneof == null && t.isWord('message')) {
      m.messages.add(_message('${m.fullName}.'));
    } else if (oneof == null && t.isWord('enum')) {
      m.enums.add(_enum('${m.fullName}.'));
    } else if (oneof == null && t.isWord('oneof')) {
      _next();
      ProtoOneof o = ProtoOneof(_ident());
      _symbol('{');
      while (!_peek.isSymbol('}')) {
        _messageItem(m, o);
      }
      _symbol('}');
      m.oneofs.add(o);
    } else if (oneof == null &&
        (t.isWord('reserved') || t.isWord('extensions'))) {
      _skipStatement();
    } else if (oneof == null && t.isWord('extend')) {
      _next();
      _fullIdent();
      _skipBlock();
    } else if (oneof == null && t.isWord('map') && _ahead(1).isSymbol('<')) {
      _next();
      _symbol('<');
      _Token keyToken = _peek;
      String key = _fullIdent();
      if (!mapKeyTypes.contains(key)) {
        _fail(keyToken, 'A map key can not be "$key"');
      }
      _symbol(',');
      String value = _fullIdent();
      _symbol('>');
      _field(m, null, ProtoLabel.repeated, value, key);
    } else {
      ProtoLabel label = ProtoLabel.none;
      if (oneof == null) {
        if (t.isWord('repeated')) label = ProtoLabel.repeated;
        if (t.isWord('optional')) label = ProtoLabel.optional;
        if (t.isWord('required')) label = ProtoLabel.required;
        if (label != ProtoLabel.none) _next();
      }
      if (_peek.isWord('group')) {
        _fail(_peek, 'Groups are not supported: use a message field');
      }
      String type = _fullIdent();
      _field(m, oneof, label, type, null);
    }
  }

  void _field(
    ProtoMessage m,
    ProtoOneof? oneof,
    ProtoLabel label,
    String type,
    String? mapKey,
  ) {
    String name = _ident();
    _symbol('=');
    _Token numberToken = _peek;
    int number = _int();
    if (number < 1 ||
        number > 536870911 ||
        (number >= 19000 && number <= 19999)) {
      _fail(numberToken, 'Field number $number is not allowed');
    }
    bool? packed;
    String? defaultValue;
    if (_peek.isSymbol('[')) {
      _next();
      while (true) {
        String option = _optionName();
        _symbol('=');
        String value = _constant();
        if (option == 'packed') packed = value == 'true';
        if (option == 'default') defaultValue = value;
        if (_peek.isSymbol(',')) {
          _next();
          continue;
        }
        _symbol(']');
        break;
      }
    }
    _symbol(';');
    ProtoField f = ProtoField(
      name: name,
      number: number,
      type: type,
      label: label,
      mapKey: mapKey,
      oneof: oneof?.name,
      packed: packed,
      defaultValue: defaultValue,
    );
    for (ProtoField other in m.fields) {
      if (other.number == number) {
        _fail(numberToken, 'Field number $number is used twice in ${m.name}');
      }
    }
    m.fields.add(f);
    oneof?.fields.add(f);
  }

  ProtoEnum _enum(String prefix) {
    _word('enum');
    String name = _ident();
    ProtoEnum e = ProtoEnum(name, '$prefix$name');
    _symbol('{');
    while (!_peek.isSymbol('}')) {
      _Token t = _peek;
      if (t.kind == _Kind.end) _fail(t, 'The enum has no end');
      if (t.isSymbol(';')) {
        _next();
      } else if (t.isWord('option')) {
        _skipOption();
      } else if (t.isWord('reserved')) {
        _skipStatement();
      } else {
        String value = _ident();
        _symbol('=');
        int number = _int();
        if (_peek.isSymbol('[')) _skipBrackets();
        _symbol(';');
        e.values.add(ProtoEnumValue(value, number));
      }
    }
    _symbol('}');
    if (e.values.isEmpty) _fail(_peek, 'The enum $name has no value');
    return e;
  }

  ProtoService _service(String prefix) {
    _word('service');
    String name = _ident();
    ProtoService s = ProtoService(name, '$prefix$name');
    _symbol('{');
    while (!_peek.isSymbol('}')) {
      _Token t = _peek;
      if (t.kind == _Kind.end) _fail(t, 'The service has no end');
      if (t.isSymbol(';')) {
        _next();
      } else if (t.isWord('option')) {
        _skipOption();
      } else if (t.isWord('rpc')) {
        _next();
        String method = _ident();
        _symbol('(');
        bool clientStreaming = _streamWord();
        String input = _fullIdent();
        _symbol(')');
        _word('returns');
        _symbol('(');
        bool serverStreaming = _streamWord();
        String output = _fullIdent();
        _symbol(')');
        if (_peek.isSymbol('{')) {
          _skipBlock();
        } else {
          _symbol(';');
        }
        s.methods.add(
          ProtoMethod(
            name: method,
            input: input,
            output: output,
            clientStreaming: clientStreaming,
            serverStreaming: serverStreaming,
          ),
        );
      } else {
        _fail(t, 'Unexpected "${t.text}" in a service');
      }
    }
    _symbol('}');
    return s;
  }

  /// `stream` before a type. A type named `stream` is still a type.
  bool _streamWord() {
    if (_peek.isWord('stream') && !_ahead(1).isSymbol(')')) {
      _next();
      return true;
    }
    return false;
  }

  // ---- small parts ----

  _Token get _peek => _tokens[_at];

  _Token _ahead(int n) => _tokens[_at + n < _tokens.length ? _at + n : _at];

  _Token _next() => _tokens[_at++];

  void _symbol(String s) {
    _Token t = _next();
    if (!t.isSymbol(s)) _fail(t, 'Expected "$s", found "${t.text}"');
  }

  void _word(String w) {
    _Token t = _next();
    if (!t.isWord(w)) _fail(t, 'Expected "$w", found "${t.text}"');
  }

  String _ident() {
    _Token t = _next();
    if (t.kind != _Kind.ident) _fail(t, 'Expected a name, found "${t.text}"');
    return t.text;
  }

  /// `a.b.c`, also `.a.b` (a name from the root)
  String _fullIdent() {
    StringBuffer out = StringBuffer();
    if (_peek.isSymbol('.')) {
      _next();
      out.write('.');
    }
    out.write(_ident());
    while (_peek.isSymbol('.')) {
      _next();
      out
        ..write('.')
        ..write(_ident());
    }
    return out.toString();
  }

  String _stringValue() {
    _Token t = _next();
    if (t.kind != _Kind.string) {
      _fail(t, 'Expected a quoted text, found "${t.text}"');
    }
    StringBuffer out = StringBuffer(t.text);
    // "a" "b" is one text
    while (_peek.kind == _Kind.string) {
      out.write(_next().text);
    }
    return out.toString();
  }

  int _int() {
    _Token t = _next();
    bool negative = false;
    if (t.isSymbol('-')) {
      negative = true;
      t = _next();
    }
    int? v;
    if (t.kind == _Kind.number) {
      String text = t.text.toLowerCase();
      if (text.startsWith('0x')) {
        v = int.tryParse(text.substring(2), radix: 16);
      } else if (text.length > 1 && text.startsWith('0')) {
        v = int.tryParse(text.substring(1), radix: 8);
      } else {
        v = int.tryParse(text);
      }
    }
    if (v == null) _fail(t, 'Expected a whole number, found "${t.text}"');
    return negative ? -v : v;
  }

  /// `name`, `a.b`, or `(custom.option).field`
  String _optionName() {
    StringBuffer out = StringBuffer();
    while (true) {
      if (_peek.isSymbol('(')) {
        _next();
        out.write('(${_fullIdent()})');
        _symbol(')');
      } else {
        out.write(_ident());
      }
      if (!_peek.isSymbol('.')) return out.toString();
      _next();
      out.write('.');
    }
  }

  /// a constant: a name, a number (with a sign), a text, or `{...}`
  String _constant() {
    _Token t = _peek;
    if (t.isSymbol('{')) {
      _skipBlock();
      return '';
    }
    if (t.kind == _Kind.string) return _stringValue();
    if (t.isSymbol('-') || t.isSymbol('+')) {
      _next();
      _Token n = _next();
      return '${t.text == '-' ? '-' : ''}${n.text}';
    }
    if (t.kind == _Kind.ident) return _fullIdent();
    _next();
    return t.text;
  }

  void _skipOption() {
    _word('option');
    _optionName();
    _symbol('=');
    _constant();
    _symbol(';');
  }

  /// up to and with the next `;`
  void _skipStatement() {
    while (!_peek.isSymbol(';')) {
      if (_peek.kind == _Kind.end) _fail(_peek, 'Expected ";"');
      _next();
    }
    _next();
  }

  void _skipBrackets() => _skipPair('[', ']');

  void _skipBlock() => _skipPair('{', '}');

  void _skipPair(String open, String close) {
    _symbol(open);
    int depth = 1;
    while (depth > 0) {
      _Token t = _next();
      if (t.kind == _Kind.end) _fail(t, 'Expected "$close"');
      if (t.isSymbol(open)) depth++;
      if (t.isSymbol(close)) depth--;
    }
  }

  Never _fail(_Token t, String message) {
    throw ProtoSyntaxError(_path, t.line, t.column, message);
  }
}
