// Made by dox_grpc from google/protobuf/struct.proto. Do not edit: run build_runner.
// ignore_for_file: type=lint, unused_import, unused_element

import 'dart:core' as $core;

/// enum google.protobuf.NullValue. A value this code does not know is kept.
extension type const NullValue($core.int value) {
  static const NullValue NULL_VALUE = NullValue(0);

  static const $core.List<NullValue> values = <NullValue>[NULL_VALUE];

  /// the value of [number], or null when this code does not know it
  static NullValue? valueOf($core.int number) => switch (number) {
    0 => NULL_VALUE,
    _ => null,
  };

  /// the name in the .proto file, or the number
  $core.String get name => switch (value) {
    0 => 'NULL_VALUE',
    _ => '$value',
  };
}
