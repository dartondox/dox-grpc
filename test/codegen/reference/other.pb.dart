// This is a generated file - do not edit.
//
// Generated from other.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class Other extends $pb.GeneratedMessage {
  factory Other({
    $core.String? note,
    $core.Iterable<$fixnum.Int64>? ids,
  }) {
    final result = Other._();
    if (note != null) result.note = note;
    if (ids != null) result.ids.addAll(ids);
    return result;
  }

  Other._();

  factory Other.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Other()..mergeFromBuffer(data, registry);
  factory Other.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Other()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Other',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'dox.codegen.other'),
      createEmptyInstance: Other.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'note')
    ..p<$fixnum.Int64>(2, _omitFieldNames ? '' : 'ids', $pb.PbFieldType.K6)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Other clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Other copyWith(void Function(Other) updates) =>
      super.copyWith((message) => updates(message as Other)) as Other;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Other() / Other.new instead')
  static Other create() => Other._();
  static $pb.GeneratedMessage $_createMessage() => Other._();
  @$core.override
  Other createEmptyInstance() => Other._();
  @$core.pragma('dart2js:noInline')
  static Other getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Other>(Other.$_createMessage);
  static Other? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get note => $_getSZ(0);
  @$pb.TagNumber(1)
  set note($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNote() => $_has(0);
  @$pb.TagNumber(1)
  void clearNote() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$fixnum.Int64> get ids => $_getList(1);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
