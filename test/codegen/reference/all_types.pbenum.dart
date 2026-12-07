// This is a generated file - do not edit.
//
// Generated from all_types.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class Color extends $pb.ProtobufEnum {
  static const Color COLOR_UNSET =
      Color._(0, _omitEnumNames ? '' : 'COLOR_UNSET');
  static const Color RED = Color._(1, _omitEnumNames ? '' : 'RED');
  static const Color GREEN = Color._(2, _omitEnumNames ? '' : 'GREEN');
  static const Color NEGATIVE = Color._(-1, _omitEnumNames ? '' : 'NEGATIVE');

  static const $core.List<Color> values = <Color>[
    COLOR_UNSET,
    RED,
    GREEN,
    NEGATIVE,
  ];

  static final $core.Map<$core.int, Color> _byValue =
      $pb.ProtobufEnum.initByValue(values);
  static Color? valueOf($core.int value) => _byValue[value];

  const Color._(super.value, super.name);
}

class Outer_Inner_Kind extends $pb.ProtobufEnum {
  static const Outer_Inner_Kind KIND_UNSET =
      Outer_Inner_Kind._(0, _omitEnumNames ? '' : 'KIND_UNSET');
  static const Outer_Inner_Kind ONE =
      Outer_Inner_Kind._(1, _omitEnumNames ? '' : 'ONE');

  static const $core.List<Outer_Inner_Kind> values = <Outer_Inner_Kind>[
    KIND_UNSET,
    ONE,
  ];

  static final $core.List<Outer_Inner_Kind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static Outer_Inner_Kind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Outer_Inner_Kind._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
