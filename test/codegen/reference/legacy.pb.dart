// This is a generated file - do not edit.
//
// Generated from legacy.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'legacy.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'legacy.pbenum.dart';

class Legacy extends $pb.GeneratedMessage {
  factory Legacy({
    $core.int? count,
    $core.String? name,
    Level? level,
    $core.double? ratio,
    $core.Iterable<$core.int>? values,
    $core.Iterable<$core.int>? packedValues,
    $core.String? quote,
    $core.bool? flag,
  }) {
    final result = Legacy._();
    if (count != null) result.count = count;
    if (name != null) result.name = name;
    if (level != null) result.level = level;
    if (ratio != null) result.ratio = ratio;
    if (values != null) result.values.addAll(values);
    if (packedValues != null) result.packedValues.addAll(packedValues);
    if (quote != null) result.quote = quote;
    if (flag != null) result.flag = flag;
    return result;
  }

  Legacy._();

  factory Legacy.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Legacy()..mergeFromBuffer(data, registry);
  factory Legacy.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Legacy()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Legacy',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'dox.codegen.legacy'),
      createEmptyInstance: Legacy.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'count', defaultOrMaker: 7)
    ..aQS(2, _omitFieldNames ? '' : 'name')
    ..aE<Level>(3, _omitFieldNames ? '' : 'level', enumValues: Level.values)
    ..aD(4, _omitFieldNames ? '' : 'ratio', defaultOrMaker: 1.5)
    ..p<$core.int>(5, _omitFieldNames ? '' : 'values', $pb.PbFieldType.P3)
    ..p<$core.int>(6, _omitFieldNames ? '' : 'packedValues', $pb.PbFieldType.K3)
    ..a<$core.String>(7, _omitFieldNames ? '' : 'quote', $pb.PbFieldType.OS,
        defaultOrMaker: 'it\'s \$5')
    ..a<$core.bool>(8, _omitFieldNames ? '' : 'flag', $pb.PbFieldType.OB,
        defaultOrMaker: true);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Legacy clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Legacy copyWith(void Function(Legacy) updates) =>
      super.copyWith((message) => updates(message as Legacy)) as Legacy;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Legacy() / Legacy.new instead')
  static Legacy create() => Legacy._();
  static $pb.GeneratedMessage $_createMessage() => Legacy._();
  @$core.override
  Legacy createEmptyInstance() => Legacy._();
  @$core.pragma('dart2js:noInline')
  static Legacy getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Legacy>(Legacy.$_createMessage);
  static Legacy? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get count => $_getI(0, 7);
  @$pb.TagNumber(1)
  set count($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCount() => $_has(0);
  @$pb.TagNumber(1)
  void clearCount() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  Level get level => $_getN(2);
  @$pb.TagNumber(3)
  set level(Level value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasLevel() => $_has(2);
  @$pb.TagNumber(3)
  void clearLevel() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get ratio => $_getN(3);
  @$pb.TagNumber(4)
  set ratio($core.double value) => $_setDouble(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRatio() => $_has(3);
  @$pb.TagNumber(4)
  void clearRatio() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$core.int> get values => $_getList(4);

  @$pb.TagNumber(6)
  $pb.PbList<$core.int> get packedValues => $_getList(5);

  @$pb.TagNumber(7)
  $core.String get quote => $_getS(6, 'it\'s \$5');
  @$pb.TagNumber(7)
  set quote($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasQuote() => $_has(6);
  @$pb.TagNumber(7)
  void clearQuote() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get flag => $_getB(7, true);
  @$pb.TagNumber(8)
  set flag($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasFlag() => $_has(7);
  @$pb.TagNumber(8)
  void clearFlag() => $_clearField(8);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
