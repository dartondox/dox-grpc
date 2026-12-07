/// The parts of a `.proto` file that the generator needs.
library;

/// One `.proto` file
class ProtoFile {
  ProtoFile(this.path);

  /// the path of the file, from the `protos` folder (eg. `a/b.proto`)
  final String path;
  String syntax = 'proto2';
  String package = '';
  final List<String> imports = <String>[];
  final List<ProtoMessage> messages = <ProtoMessage>[];
  final List<ProtoEnum> enums = <ProtoEnum>[];
  final List<ProtoService> services = <ProtoService>[];

  bool get isProto3 => syntax == 'proto3';
}

/// `message Name { ... }`
class ProtoMessage {
  ProtoMessage(this.name, this.fullName);

  final String name;

  /// with the package and the outer messages, eg. `pkg.Outer.Inner`
  final String fullName;
  final List<ProtoField> fields = <ProtoField>[];
  final List<ProtoOneof> oneofs = <ProtoOneof>[];
  final List<ProtoMessage> messages = <ProtoMessage>[];
  final List<ProtoEnum> enums = <ProtoEnum>[];
}

enum ProtoLabel { none, optional, required, repeated }

/// one field of a message
class ProtoField {
  ProtoField({
    required this.name,
    required this.number,
    required this.type,
    required this.label,
    this.mapKey,
    this.oneof,
    this.packed,
    this.defaultValue,
  });

  final String name;
  final int number;

  /// the type as written: a scalar (`int32`), or a message or enum name.
  /// For a map, the value type.
  final String type;
  final ProtoLabel label;

  /// the key type of a `map<key, value>` field, else null
  final String? mapKey;

  /// the name of its oneof, else null
  final String? oneof;

  /// `[packed = ...]`, when it is set
  final bool? packed;

  /// `[default = ...]` (proto2), as written
  final String? defaultValue;

  bool get isMap => mapKey != null;

  bool get isRepeated => label == ProtoLabel.repeated;
}

/// `oneof name { ... }`: at most one of its fields is set
class ProtoOneof {
  ProtoOneof(this.name);

  final String name;
  final List<ProtoField> fields = <ProtoField>[];
}

/// `enum Name { ... }`
class ProtoEnum {
  ProtoEnum(this.name, this.fullName);

  final String name;
  final String fullName;
  final List<ProtoEnumValue> values = <ProtoEnumValue>[];
}

class ProtoEnumValue {
  ProtoEnumValue(this.name, this.number);

  final String name;
  final int number;
}

/// `service Name { rpc ... }`
class ProtoService {
  ProtoService(this.name, this.fullName);

  final String name;
  final String fullName;
  final List<ProtoMethod> methods = <ProtoMethod>[];
}

class ProtoMethod {
  ProtoMethod({
    required this.name,
    required this.input,
    required this.output,
    required this.clientStreaming,
    required this.serverStreaming,
  });

  final String name;
  final String input;
  final String output;
  final bool clientStreaming;
  final bool serverStreaming;
}
