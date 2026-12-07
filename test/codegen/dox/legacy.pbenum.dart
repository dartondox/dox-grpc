// Made by dox_grpc from legacy.proto. Do not edit: run build_runner.
// ignore_for_file: type=lint, unused_import, unused_element

import 'dart:core' as $core;

/// enum dox.codegen.legacy.Level. A value this code does not know is kept.
extension type const Level($core.int value) {
  static const Level LOW = Level(1);
  static const Level HIGH = Level(2);

  static const $core.List<Level> values = <Level>[LOW, HIGH];

  /// the value of [number], or null when this code does not know it
  static Level? valueOf($core.int number) => switch (number) {
    1 => LOW,
    2 => HIGH,
    _ => null,
  };

  /// the name in the .proto file, or the number
  $core.String get name => switch (value) {
    1 => 'LOW',
    2 => 'HIGH',
    _ => '$value',
  };
}
