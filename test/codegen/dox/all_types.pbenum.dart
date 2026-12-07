// Made by dox_grpc from all_types.proto. Do not edit: run build_runner.
// ignore_for_file: type=lint, unused_import, unused_element

import 'dart:core' as $core;

/// enum dox.codegen.Color. A value this code does not know is kept.
extension type const Color($core.int value) {
  static const Color COLOR_UNSET = Color(0);
  static const Color RED = Color(1);
  static const Color GREEN = Color(2);
  static const Color NEGATIVE = Color(-1);

  static const $core.List<Color> values = <Color>[
    COLOR_UNSET,
    RED,
    GREEN,
    NEGATIVE,
  ];

  /// the value of [number], or null when this code does not know it
  static Color? valueOf($core.int number) => switch (number) {
    0 => COLOR_UNSET,
    1 => RED,
    2 => GREEN,
    -1 => NEGATIVE,
    _ => null,
  };

  /// the name in the .proto file, or the number
  $core.String get name => switch (value) {
    0 => 'COLOR_UNSET',
    1 => 'RED',
    2 => 'GREEN',
    -1 => 'NEGATIVE',
    _ => '$value',
  };
}

/// enum dox.codegen.Outer.Inner.Kind. A value this code does not know is kept.
extension type const Outer_Inner_Kind($core.int value) {
  static const Outer_Inner_Kind KIND_UNSET = Outer_Inner_Kind(0);
  static const Outer_Inner_Kind ONE = Outer_Inner_Kind(1);

  static const $core.List<Outer_Inner_Kind> values = <Outer_Inner_Kind>[
    KIND_UNSET,
    ONE,
  ];

  /// the value of [number], or null when this code does not know it
  static Outer_Inner_Kind? valueOf($core.int number) => switch (number) {
    0 => KIND_UNSET,
    1 => ONE,
    _ => null,
  };

  /// the name in the .proto file, or the number
  $core.String get name => switch (value) {
    0 => 'KIND_UNSET',
    1 => 'ONE',
    _ => '$value',
  };
}
