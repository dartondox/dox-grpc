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

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'all_types.pbenum.dart';
import 'other.pb.dart' as $1;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'all_types.pbenum.dart';

class Scalars extends $pb.GeneratedMessage {
  factory Scalars({
    $core.double? fDouble,
    $core.double? fFloat,
    $core.int? fInt32,
    $fixnum.Int64? fInt64,
    $core.int? fUint32,
    $fixnum.Int64? fUint64,
    $core.int? fSint32,
    $fixnum.Int64? fSint64,
    $core.int? fFixed32,
    $fixnum.Int64? fFixed64,
    $core.int? fSfixed32,
    $fixnum.Int64? fSfixed64,
    $core.bool? fBool,
    $core.String? fString,
    $core.List<$core.int>? fBytes,
    Color? fEnum,
    $core.int? bigNumberField,
  }) {
    final result = Scalars._();
    if (fDouble != null) result.fDouble = fDouble;
    if (fFloat != null) result.fFloat = fFloat;
    if (fInt32 != null) result.fInt32 = fInt32;
    if (fInt64 != null) result.fInt64 = fInt64;
    if (fUint32 != null) result.fUint32 = fUint32;
    if (fUint64 != null) result.fUint64 = fUint64;
    if (fSint32 != null) result.fSint32 = fSint32;
    if (fSint64 != null) result.fSint64 = fSint64;
    if (fFixed32 != null) result.fFixed32 = fFixed32;
    if (fFixed64 != null) result.fFixed64 = fFixed64;
    if (fSfixed32 != null) result.fSfixed32 = fSfixed32;
    if (fSfixed64 != null) result.fSfixed64 = fSfixed64;
    if (fBool != null) result.fBool = fBool;
    if (fString != null) result.fString = fString;
    if (fBytes != null) result.fBytes = fBytes;
    if (fEnum != null) result.fEnum = fEnum;
    if (bigNumberField != null) result.bigNumberField = bigNumberField;
    return result;
  }

  Scalars._();

  factory Scalars.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Scalars()..mergeFromBuffer(data, registry);
  factory Scalars.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Scalars()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Scalars',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'dox.codegen'),
      createEmptyInstance: Scalars.$_createMessage)
    ..aD(1, _omitFieldNames ? '' : 'fDouble')
    ..aD(2, _omitFieldNames ? '' : 'fFloat', fieldType: $pb.PbFieldType.OF)
    ..aI(3, _omitFieldNames ? '' : 'fInt32')
    ..aInt64(4, _omitFieldNames ? '' : 'fInt64')
    ..aI(5, _omitFieldNames ? '' : 'fUint32', fieldType: $pb.PbFieldType.OU3)
    ..a<$fixnum.Int64>(6, _omitFieldNames ? '' : 'fUint64', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(7, _omitFieldNames ? '' : 'fSint32', fieldType: $pb.PbFieldType.OS3)
    ..a<$fixnum.Int64>(8, _omitFieldNames ? '' : 'fSint64', $pb.PbFieldType.OS6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(9, _omitFieldNames ? '' : 'fFixed32', fieldType: $pb.PbFieldType.OF3)
    ..a<$fixnum.Int64>(
        10, _omitFieldNames ? '' : 'fFixed64', $pb.PbFieldType.OF6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(11, _omitFieldNames ? '' : 'fSfixed32',
        fieldType: $pb.PbFieldType.OSF3)
    ..a<$fixnum.Int64>(
        12, _omitFieldNames ? '' : 'fSfixed64', $pb.PbFieldType.OSF6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(13, _omitFieldNames ? '' : 'fBool')
    ..aOS(14, _omitFieldNames ? '' : 'fString')
    ..a<$core.List<$core.int>>(
        15, _omitFieldNames ? '' : 'fBytes', $pb.PbFieldType.OY)
    ..aE<Color>(16, _omitFieldNames ? '' : 'fEnum', enumValues: Color.values)
    ..aI(536870911, _omitFieldNames ? '' : 'bigNumberField')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Scalars clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Scalars copyWith(void Function(Scalars) updates) =>
      super.copyWith((message) => updates(message as Scalars)) as Scalars;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Scalars() / Scalars.new instead')
  static Scalars create() => Scalars._();
  static $pb.GeneratedMessage $_createMessage() => Scalars._();
  @$core.override
  Scalars createEmptyInstance() => Scalars._();
  @$core.pragma('dart2js:noInline')
  static Scalars getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Scalars>(Scalars.$_createMessage);
  static Scalars? _defaultInstance;

  @$pb.TagNumber(1)
  $core.double get fDouble => $_getN(0);
  @$pb.TagNumber(1)
  set fDouble($core.double value) => $_setDouble(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFDouble() => $_has(0);
  @$pb.TagNumber(1)
  void clearFDouble() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get fFloat => $_getN(1);
  @$pb.TagNumber(2)
  set fFloat($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFFloat() => $_has(1);
  @$pb.TagNumber(2)
  void clearFFloat() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get fInt32 => $_getIZ(2);
  @$pb.TagNumber(3)
  set fInt32($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFInt32() => $_has(2);
  @$pb.TagNumber(3)
  void clearFInt32() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get fInt64 => $_getI64(3);
  @$pb.TagNumber(4)
  set fInt64($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasFInt64() => $_has(3);
  @$pb.TagNumber(4)
  void clearFInt64() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get fUint32 => $_getIZ(4);
  @$pb.TagNumber(5)
  set fUint32($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasFUint32() => $_has(4);
  @$pb.TagNumber(5)
  void clearFUint32() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get fUint64 => $_getI64(5);
  @$pb.TagNumber(6)
  set fUint64($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasFUint64() => $_has(5);
  @$pb.TagNumber(6)
  void clearFUint64() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get fSint32 => $_getIZ(6);
  @$pb.TagNumber(7)
  set fSint32($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasFSint32() => $_has(6);
  @$pb.TagNumber(7)
  void clearFSint32() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get fSint64 => $_getI64(7);
  @$pb.TagNumber(8)
  set fSint64($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasFSint64() => $_has(7);
  @$pb.TagNumber(8)
  void clearFSint64() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get fFixed32 => $_getIZ(8);
  @$pb.TagNumber(9)
  set fFixed32($core.int value) => $_setUnsignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasFFixed32() => $_has(8);
  @$pb.TagNumber(9)
  void clearFFixed32() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get fFixed64 => $_getI64(9);
  @$pb.TagNumber(10)
  set fFixed64($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasFFixed64() => $_has(9);
  @$pb.TagNumber(10)
  void clearFFixed64() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.int get fSfixed32 => $_getIZ(10);
  @$pb.TagNumber(11)
  set fSfixed32($core.int value) => $_setSignedInt32(10, value);
  @$pb.TagNumber(11)
  $core.bool hasFSfixed32() => $_has(10);
  @$pb.TagNumber(11)
  void clearFSfixed32() => $_clearField(11);

  @$pb.TagNumber(12)
  $fixnum.Int64 get fSfixed64 => $_getI64(11);
  @$pb.TagNumber(12)
  set fSfixed64($fixnum.Int64 value) => $_setInt64(11, value);
  @$pb.TagNumber(12)
  $core.bool hasFSfixed64() => $_has(11);
  @$pb.TagNumber(12)
  void clearFSfixed64() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.bool get fBool => $_getBF(12);
  @$pb.TagNumber(13)
  set fBool($core.bool value) => $_setBool(12, value);
  @$pb.TagNumber(13)
  $core.bool hasFBool() => $_has(12);
  @$pb.TagNumber(13)
  void clearFBool() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get fString => $_getSZ(13);
  @$pb.TagNumber(14)
  set fString($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasFString() => $_has(13);
  @$pb.TagNumber(14)
  void clearFString() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.List<$core.int> get fBytes => $_getN(14);
  @$pb.TagNumber(15)
  set fBytes($core.List<$core.int> value) => $_setBytes(14, value);
  @$pb.TagNumber(15)
  $core.bool hasFBytes() => $_has(14);
  @$pb.TagNumber(15)
  void clearFBytes() => $_clearField(15);

  @$pb.TagNumber(16)
  Color get fEnum => $_getN(15);
  @$pb.TagNumber(16)
  set fEnum(Color value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasFEnum() => $_has(15);
  @$pb.TagNumber(16)
  void clearFEnum() => $_clearField(16);

  @$pb.TagNumber(536870911)
  $core.int get bigNumberField => $_getIZ(16);
  @$pb.TagNumber(536870911)
  set bigNumberField($core.int value) => $_setSignedInt32(16, value);
  @$pb.TagNumber(536870911)
  $core.bool hasBigNumberField() => $_has(16);
  @$pb.TagNumber(536870911)
  void clearBigNumberField() => $_clearField(536870911);
}

class Optionals extends $pb.GeneratedMessage {
  factory Optionals({
    $core.int? oInt32,
    $core.String? oString,
    $core.bool? oBool,
    Color? oEnum,
    $core.List<$core.int>? oBytes,
  }) {
    final result = Optionals._();
    if (oInt32 != null) result.oInt32 = oInt32;
    if (oString != null) result.oString = oString;
    if (oBool != null) result.oBool = oBool;
    if (oEnum != null) result.oEnum = oEnum;
    if (oBytes != null) result.oBytes = oBytes;
    return result;
  }

  Optionals._();

  factory Optionals.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Optionals()..mergeFromBuffer(data, registry);
  factory Optionals.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Optionals()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Optionals',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'dox.codegen'),
      createEmptyInstance: Optionals.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'oInt32')
    ..aOS(2, _omitFieldNames ? '' : 'oString')
    ..aOB(3, _omitFieldNames ? '' : 'oBool')
    ..aE<Color>(4, _omitFieldNames ? '' : 'oEnum', enumValues: Color.values)
    ..a<$core.List<$core.int>>(
        5, _omitFieldNames ? '' : 'oBytes', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Optionals clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Optionals copyWith(void Function(Optionals) updates) =>
      super.copyWith((message) => updates(message as Optionals)) as Optionals;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Optionals() / Optionals.new instead')
  static Optionals create() => Optionals._();
  static $pb.GeneratedMessage $_createMessage() => Optionals._();
  @$core.override
  Optionals createEmptyInstance() => Optionals._();
  @$core.pragma('dart2js:noInline')
  static Optionals getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Optionals>(Optionals.$_createMessage);
  static Optionals? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get oInt32 => $_getIZ(0);
  @$pb.TagNumber(1)
  set oInt32($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOInt32() => $_has(0);
  @$pb.TagNumber(1)
  void clearOInt32() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get oString => $_getSZ(1);
  @$pb.TagNumber(2)
  set oString($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOString() => $_has(1);
  @$pb.TagNumber(2)
  void clearOString() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get oBool => $_getBF(2);
  @$pb.TagNumber(3)
  set oBool($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOBool() => $_has(2);
  @$pb.TagNumber(3)
  void clearOBool() => $_clearField(3);

  @$pb.TagNumber(4)
  Color get oEnum => $_getN(3);
  @$pb.TagNumber(4)
  set oEnum(Color value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasOEnum() => $_has(3);
  @$pb.TagNumber(4)
  void clearOEnum() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.List<$core.int> get oBytes => $_getN(4);
  @$pb.TagNumber(5)
  set oBytes($core.List<$core.int> value) => $_setBytes(4, value);
  @$pb.TagNumber(5)
  $core.bool hasOBytes() => $_has(4);
  @$pb.TagNumber(5)
  void clearOBytes() => $_clearField(5);
}

class Repeats extends $pb.GeneratedMessage {
  factory Repeats({
    $core.Iterable<$core.int>? rInt32,
    $core.Iterable<$fixnum.Int64>? rSint64,
    $core.Iterable<$core.double>? rDouble,
    $core.Iterable<$core.int>? rFixed32,
    $core.Iterable<$core.bool>? rBool,
    $core.Iterable<Color>? rEnum,
    $core.Iterable<$core.String>? rString,
    $core.Iterable<$core.List<$core.int>>? rBytes,
    $core.Iterable<Scalars>? rMessage,
    $core.Iterable<$core.int>? rUnpacked,
  }) {
    final result = Repeats._();
    if (rInt32 != null) result.rInt32.addAll(rInt32);
    if (rSint64 != null) result.rSint64.addAll(rSint64);
    if (rDouble != null) result.rDouble.addAll(rDouble);
    if (rFixed32 != null) result.rFixed32.addAll(rFixed32);
    if (rBool != null) result.rBool.addAll(rBool);
    if (rEnum != null) result.rEnum.addAll(rEnum);
    if (rString != null) result.rString.addAll(rString);
    if (rBytes != null) result.rBytes.addAll(rBytes);
    if (rMessage != null) result.rMessage.addAll(rMessage);
    if (rUnpacked != null) result.rUnpacked.addAll(rUnpacked);
    return result;
  }

  Repeats._();

  factory Repeats.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Repeats()..mergeFromBuffer(data, registry);
  factory Repeats.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Repeats()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Repeats',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'dox.codegen'),
      createEmptyInstance: Repeats.$_createMessage)
    ..p<$core.int>(1, _omitFieldNames ? '' : 'rInt32', $pb.PbFieldType.K3)
    ..p<$fixnum.Int64>(2, _omitFieldNames ? '' : 'rSint64', $pb.PbFieldType.KS6)
    ..p<$core.double>(3, _omitFieldNames ? '' : 'rDouble', $pb.PbFieldType.KD)
    ..p<$core.int>(4, _omitFieldNames ? '' : 'rFixed32', $pb.PbFieldType.KF3)
    ..p<$core.bool>(5, _omitFieldNames ? '' : 'rBool', $pb.PbFieldType.KB)
    ..pc<Color>(6, _omitFieldNames ? '' : 'rEnum', $pb.PbFieldType.KE,
        valueOf: Color.valueOf,
        enumValues: Color.values,
        defaultEnumValue: Color.COLOR_UNSET)
    ..pPS(7, _omitFieldNames ? '' : 'rString')
    ..p<$core.List<$core.int>>(
        8, _omitFieldNames ? '' : 'rBytes', $pb.PbFieldType.PY)
    ..pPM<Scalars>(9, _omitFieldNames ? '' : 'rMessage',
        subBuilder: Scalars.$_createMessage)
    ..p<$core.int>(10, _omitFieldNames ? '' : 'rUnpacked', $pb.PbFieldType.P3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Repeats clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Repeats copyWith(void Function(Repeats) updates) =>
      super.copyWith((message) => updates(message as Repeats)) as Repeats;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Repeats() / Repeats.new instead')
  static Repeats create() => Repeats._();
  static $pb.GeneratedMessage $_createMessage() => Repeats._();
  @$core.override
  Repeats createEmptyInstance() => Repeats._();
  @$core.pragma('dart2js:noInline')
  static Repeats getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Repeats>(Repeats.$_createMessage);
  static Repeats? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.int> get rInt32 => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<$fixnum.Int64> get rSint64 => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<$core.double> get rDouble => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<$core.int> get rFixed32 => $_getList(3);

  @$pb.TagNumber(5)
  $pb.PbList<$core.bool> get rBool => $_getList(4);

  @$pb.TagNumber(6)
  $pb.PbList<Color> get rEnum => $_getList(5);

  @$pb.TagNumber(7)
  $pb.PbList<$core.String> get rString => $_getList(6);

  @$pb.TagNumber(8)
  $pb.PbList<$core.List<$core.int>> get rBytes => $_getList(7);

  @$pb.TagNumber(9)
  $pb.PbList<Scalars> get rMessage => $_getList(8);

  @$pb.TagNumber(10)
  $pb.PbList<$core.int> get rUnpacked => $_getList(9);
}

class Maps extends $pb.GeneratedMessage {
  factory Maps({
    $core.Iterable<$core.MapEntry<$core.String, $core.int>>? mStringInt,
    $core.Iterable<$core.MapEntry<$fixnum.Int64, $core.String>>? mIntString,
    $core.Iterable<$core.MapEntry<$core.bool, Scalars>>? mBoolMessage,
    $core.Iterable<$core.MapEntry<$core.int, Color>>? mSintEnum,
    $core.Iterable<$core.MapEntry<$core.String, $core.List<$core.int>>>?
        mStringBytes,
  }) {
    final result = Maps._();
    if (mStringInt != null) result.mStringInt.addEntries(mStringInt);
    if (mIntString != null) result.mIntString.addEntries(mIntString);
    if (mBoolMessage != null) result.mBoolMessage.addEntries(mBoolMessage);
    if (mSintEnum != null) result.mSintEnum.addEntries(mSintEnum);
    if (mStringBytes != null) result.mStringBytes.addEntries(mStringBytes);
    return result;
  }

  Maps._();

  factory Maps.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Maps()..mergeFromBuffer(data, registry);
  factory Maps.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Maps()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Maps',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'dox.codegen'),
      createEmptyInstance: Maps.$_createMessage)
    ..m<$core.String, $core.int>(1, _omitFieldNames ? '' : 'mStringInt',
        entryClassName: 'Maps.MStringIntEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.O3,
        packageName: const $pb.PackageName('dox.codegen'))
    ..m<$fixnum.Int64, $core.String>(2, _omitFieldNames ? '' : 'mIntString',
        entryClassName: 'Maps.MIntStringEntry',
        keyFieldType: $pb.PbFieldType.O6,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('dox.codegen'))
    ..m<$core.bool, Scalars>(3, _omitFieldNames ? '' : 'mBoolMessage',
        entryClassName: 'Maps.MBoolMessageEntry',
        keyFieldType: $pb.PbFieldType.OB,
        valueFieldType: $pb.PbFieldType.OM,
        valueCreator: Scalars.$_createMessage,
        valueDefaultOrMaker: Scalars.getDefault,
        packageName: const $pb.PackageName('dox.codegen'))
    ..m<$core.int, Color>(4, _omitFieldNames ? '' : 'mSintEnum',
        entryClassName: 'Maps.MSintEnumEntry',
        keyFieldType: $pb.PbFieldType.OS3,
        valueFieldType: $pb.PbFieldType.OE,
        valueOf: Color.valueOf,
        enumValues: Color.values,
        valueDefaultOrMaker: Color.COLOR_UNSET,
        defaultEnumValue: Color.COLOR_UNSET,
        packageName: const $pb.PackageName('dox.codegen'))
    ..m<$core.String, $core.List<$core.int>>(
        5, _omitFieldNames ? '' : 'mStringBytes',
        entryClassName: 'Maps.MStringBytesEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OY,
        packageName: const $pb.PackageName('dox.codegen'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Maps clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Maps copyWith(void Function(Maps) updates) =>
      super.copyWith((message) => updates(message as Maps)) as Maps;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Maps() / Maps.new instead')
  static Maps create() => Maps._();
  static $pb.GeneratedMessage $_createMessage() => Maps._();
  @$core.override
  Maps createEmptyInstance() => Maps._();
  @$core.pragma('dart2js:noInline')
  static Maps getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Maps>(Maps.$_createMessage);
  static Maps? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbMap<$core.String, $core.int> get mStringInt => $_getMap(0);

  @$pb.TagNumber(2)
  $pb.PbMap<$fixnum.Int64, $core.String> get mIntString => $_getMap(1);

  @$pb.TagNumber(3)
  $pb.PbMap<$core.bool, Scalars> get mBoolMessage => $_getMap(2);

  @$pb.TagNumber(4)
  $pb.PbMap<$core.int, Color> get mSintEnum => $_getMap(3);

  @$pb.TagNumber(5)
  $pb.PbMap<$core.String, $core.List<$core.int>> get mStringBytes =>
      $_getMap(4);
}

class Outer_Inner extends $pb.GeneratedMessage {
  factory Outer_Inner({
    $core.String? name,
    Outer_Inner_Kind? kind,
    Outer_Inner? child,
  }) {
    final result = Outer_Inner._();
    if (name != null) result.name = name;
    if (kind != null) result.kind = kind;
    if (child != null) result.child = child;
    return result;
  }

  Outer_Inner._();

  factory Outer_Inner.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Outer_Inner()..mergeFromBuffer(data, registry);
  factory Outer_Inner.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Outer_Inner()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Outer.Inner',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'dox.codegen'),
      createEmptyInstance: Outer_Inner.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aE<Outer_Inner_Kind>(2, _omitFieldNames ? '' : 'kind',
        enumValues: Outer_Inner_Kind.values)
    ..aOM<Outer_Inner>(3, _omitFieldNames ? '' : 'child',
        subBuilder: Outer_Inner.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Outer_Inner clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Outer_Inner copyWith(void Function(Outer_Inner) updates) =>
      super.copyWith((message) => updates(message as Outer_Inner))
          as Outer_Inner;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Outer_Inner() / Outer_Inner.new instead')
  static Outer_Inner create() => Outer_Inner._();
  static $pb.GeneratedMessage $_createMessage() => Outer_Inner._();
  @$core.override
  Outer_Inner createEmptyInstance() => Outer_Inner._();
  @$core.pragma('dart2js:noInline')
  static Outer_Inner getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Outer_Inner>(
          Outer_Inner.$_createMessage);
  static Outer_Inner? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  Outer_Inner_Kind get kind => $_getN(1);
  @$pb.TagNumber(2)
  set kind(Outer_Inner_Kind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => $_clearField(2);

  @$pb.TagNumber(3)
  Outer_Inner get child => $_getN(2);
  @$pb.TagNumber(3)
  set child(Outer_Inner value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasChild() => $_has(2);
  @$pb.TagNumber(3)
  void clearChild() => $_clearField(3);
  @$pb.TagNumber(3)
  Outer_Inner ensureChild() => $_ensure(2);
}

enum Outer_Choice { cText, cNumber, cInner, cBytes, notSet }

class Outer extends $pb.GeneratedMessage {
  factory Outer({
    Outer_Inner? inner,
    $core.Iterable<Outer_Inner>? inners,
    $core.String? cText,
    $core.int? cNumber,
    Outer_Inner? cInner,
    $core.List<$core.int>? cBytes,
    $1.Other? other,
    $1.Other? otherFull,
  }) {
    final result = Outer._();
    if (inner != null) result.inner = inner;
    if (inners != null) result.inners.addAll(inners);
    if (cText != null) result.cText = cText;
    if (cNumber != null) result.cNumber = cNumber;
    if (cInner != null) result.cInner = cInner;
    if (cBytes != null) result.cBytes = cBytes;
    if (other != null) result.other = other;
    if (otherFull != null) result.otherFull = otherFull;
    return result;
  }

  Outer._();

  factory Outer.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Outer()..mergeFromBuffer(data, registry);
  factory Outer.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Outer()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, Outer_Choice> _Outer_ChoiceByTag = {
    3: Outer_Choice.cText,
    4: Outer_Choice.cNumber,
    5: Outer_Choice.cInner,
    6: Outer_Choice.cBytes,
    0: Outer_Choice.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Outer',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'dox.codegen'),
      createEmptyInstance: Outer.$_createMessage)
    ..oo(0, [3, 4, 5, 6])
    ..aOM<Outer_Inner>(1, _omitFieldNames ? '' : 'inner',
        subBuilder: Outer_Inner.$_createMessage)
    ..pPM<Outer_Inner>(2, _omitFieldNames ? '' : 'inners',
        subBuilder: Outer_Inner.$_createMessage)
    ..aOS(3, _omitFieldNames ? '' : 'cText')
    ..aI(4, _omitFieldNames ? '' : 'cNumber')
    ..aOM<Outer_Inner>(5, _omitFieldNames ? '' : 'cInner',
        subBuilder: Outer_Inner.$_createMessage)
    ..a<$core.List<$core.int>>(
        6, _omitFieldNames ? '' : 'cBytes', $pb.PbFieldType.OY)
    ..aOM<$1.Other>(7, _omitFieldNames ? '' : 'other',
        subBuilder: $1.Other.$_createMessage)
    ..aOM<$1.Other>(8, _omitFieldNames ? '' : 'otherFull',
        subBuilder: $1.Other.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Outer clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Outer copyWith(void Function(Outer) updates) =>
      super.copyWith((message) => updates(message as Outer)) as Outer;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Outer() / Outer.new instead')
  static Outer create() => Outer._();
  static $pb.GeneratedMessage $_createMessage() => Outer._();
  @$core.override
  Outer createEmptyInstance() => Outer._();
  @$core.pragma('dart2js:noInline')
  static Outer getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Outer>(Outer.$_createMessage);
  static Outer? _defaultInstance;

  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  @$pb.TagNumber(6)
  Outer_Choice whichChoice() => _Outer_ChoiceByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  @$pb.TagNumber(6)
  void clearChoice() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  Outer_Inner get inner => $_getN(0);
  @$pb.TagNumber(1)
  set inner(Outer_Inner value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasInner() => $_has(0);
  @$pb.TagNumber(1)
  void clearInner() => $_clearField(1);
  @$pb.TagNumber(1)
  Outer_Inner ensureInner() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<Outer_Inner> get inners => $_getList(1);

  @$pb.TagNumber(3)
  $core.String get cText => $_getSZ(2);
  @$pb.TagNumber(3)
  set cText($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCText() => $_has(2);
  @$pb.TagNumber(3)
  void clearCText() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get cNumber => $_getIZ(3);
  @$pb.TagNumber(4)
  set cNumber($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCNumber() => $_has(3);
  @$pb.TagNumber(4)
  void clearCNumber() => $_clearField(4);

  @$pb.TagNumber(5)
  Outer_Inner get cInner => $_getN(4);
  @$pb.TagNumber(5)
  set cInner(Outer_Inner value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasCInner() => $_has(4);
  @$pb.TagNumber(5)
  void clearCInner() => $_clearField(5);
  @$pb.TagNumber(5)
  Outer_Inner ensureCInner() => $_ensure(4);

  @$pb.TagNumber(6)
  $core.List<$core.int> get cBytes => $_getN(5);
  @$pb.TagNumber(6)
  set cBytes($core.List<$core.int> value) => $_setBytes(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCBytes() => $_has(5);
  @$pb.TagNumber(6)
  void clearCBytes() => $_clearField(6);

  @$pb.TagNumber(7)
  $1.Other get other => $_getN(6);
  @$pb.TagNumber(7)
  set other($1.Other value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasOther() => $_has(6);
  @$pb.TagNumber(7)
  void clearOther() => $_clearField(7);
  @$pb.TagNumber(7)
  $1.Other ensureOther() => $_ensure(6);

  @$pb.TagNumber(8)
  $1.Other get otherFull => $_getN(7);
  @$pb.TagNumber(8)
  set otherFull($1.Other value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasOtherFull() => $_has(7);
  @$pb.TagNumber(8)
  void clearOtherFull() => $_clearField(8);
  @$pb.TagNumber(8)
  $1.Other ensureOtherFull() => $_ensure(7);
}

class Empty extends $pb.GeneratedMessage {
  factory Empty() => Empty._();

  Empty._();

  factory Empty.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Empty()..mergeFromBuffer(data, registry);
  factory Empty.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Empty()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Empty',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'dox.codegen'),
      createEmptyInstance: Empty.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Empty clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Empty copyWith(void Function(Empty) updates) =>
      super.copyWith((message) => updates(message as Empty)) as Empty;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Empty() / Empty.new instead')
  static Empty create() => Empty._();
  static $pb.GeneratedMessage $_createMessage() => Empty._();
  @$core.override
  Empty createEmptyInstance() => Empty._();
  @$core.pragma('dart2js:noInline')
  static Empty getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Empty>(Empty.$_createMessage);
  static Empty? _defaultInstance;
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
