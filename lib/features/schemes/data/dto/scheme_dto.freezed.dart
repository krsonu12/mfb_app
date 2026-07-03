// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scheme_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SchemeDto _$SchemeDtoFromJson(Map<String, dynamic> json) {
  return _SchemeDto.fromJson(json);
}

/// @nodoc
mixin _$SchemeDto {
  int get schemeCode => throw _privateConstructorUsedError;
  String get schemeName => throw _privateConstructorUsedError;

  /// Serializes this SchemeDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SchemeDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SchemeDtoCopyWith<SchemeDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SchemeDtoCopyWith<$Res> {
  factory $SchemeDtoCopyWith(SchemeDto value, $Res Function(SchemeDto) then) =
      _$SchemeDtoCopyWithImpl<$Res, SchemeDto>;
  @useResult
  $Res call({int schemeCode, String schemeName});
}

/// @nodoc
class _$SchemeDtoCopyWithImpl<$Res, $Val extends SchemeDto>
    implements $SchemeDtoCopyWith<$Res> {
  _$SchemeDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SchemeDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? schemeCode = null, Object? schemeName = null}) {
    return _then(
      _value.copyWith(
            schemeCode: null == schemeCode
                ? _value.schemeCode
                : schemeCode // ignore: cast_nullable_to_non_nullable
                      as int,
            schemeName: null == schemeName
                ? _value.schemeName
                : schemeName // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SchemeDtoImplCopyWith<$Res>
    implements $SchemeDtoCopyWith<$Res> {
  factory _$$SchemeDtoImplCopyWith(
    _$SchemeDtoImpl value,
    $Res Function(_$SchemeDtoImpl) then,
  ) = __$$SchemeDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int schemeCode, String schemeName});
}

/// @nodoc
class __$$SchemeDtoImplCopyWithImpl<$Res>
    extends _$SchemeDtoCopyWithImpl<$Res, _$SchemeDtoImpl>
    implements _$$SchemeDtoImplCopyWith<$Res> {
  __$$SchemeDtoImplCopyWithImpl(
    _$SchemeDtoImpl _value,
    $Res Function(_$SchemeDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SchemeDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? schemeCode = null, Object? schemeName = null}) {
    return _then(
      _$SchemeDtoImpl(
        schemeCode: null == schemeCode
            ? _value.schemeCode
            : schemeCode // ignore: cast_nullable_to_non_nullable
                  as int,
        schemeName: null == schemeName
            ? _value.schemeName
            : schemeName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SchemeDtoImpl implements _SchemeDto {
  const _$SchemeDtoImpl({required this.schemeCode, required this.schemeName});

  factory _$SchemeDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$SchemeDtoImplFromJson(json);

  @override
  final int schemeCode;
  @override
  final String schemeName;

  @override
  String toString() {
    return 'SchemeDto(schemeCode: $schemeCode, schemeName: $schemeName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SchemeDtoImpl &&
            (identical(other.schemeCode, schemeCode) ||
                other.schemeCode == schemeCode) &&
            (identical(other.schemeName, schemeName) ||
                other.schemeName == schemeName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, schemeCode, schemeName);

  /// Create a copy of SchemeDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SchemeDtoImplCopyWith<_$SchemeDtoImpl> get copyWith =>
      __$$SchemeDtoImplCopyWithImpl<_$SchemeDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SchemeDtoImplToJson(this);
  }
}

abstract class _SchemeDto implements SchemeDto {
  const factory _SchemeDto({
    required final int schemeCode,
    required final String schemeName,
  }) = _$SchemeDtoImpl;

  factory _SchemeDto.fromJson(Map<String, dynamic> json) =
      _$SchemeDtoImpl.fromJson;

  @override
  int get schemeCode;
  @override
  String get schemeName;

  /// Create a copy of SchemeDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SchemeDtoImplCopyWith<_$SchemeDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
