// Made by dox_grpc from edge.proto. Do not edit: run build_runner.
// ignore_for_file: type=lint, unused_import, unused_element

import 'dart:core' as $core;

/// enum dox.codegen.edge.Member. A value this code does not know is kept.
extension type const Member($core.int value) {
  static const Member values_ = Member(0);
  static const Member name_ = Member(1);
  static const Member value_ = Member(2);
  static const Member valueOf_ = Member(3);

  static const $core.List<Member> values = <Member>[
    values_,
    name_,
    value_,
    valueOf_,
  ];

  /// the value of [number], or null when this code does not know it
  static Member? valueOf($core.int number) => switch (number) {
    0 => values_,
    1 => name_,
    2 => value_,
    3 => valueOf_,
    _ => null,
  };

  /// the name in the .proto file, or the number
  $core.String get name => switch (value) {
    0 => 'values',
    1 => 'name',
    2 => 'value',
    3 => 'valueOf',
    _ => '$value',
  };
}
