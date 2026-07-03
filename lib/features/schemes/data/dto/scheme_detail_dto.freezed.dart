// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scheme_detail_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

NavEntryDto _$NavEntryDtoFromJson(Map<String, dynamic> json) {
  return _NavEntryDto.fromJson(json);
}

/// @nodoc
mixin _$NavEntryDto {
  String get date => throw _privateConstructorUsedError;
  String get nav => throw _privateConstructorUsedError;

  /// Serializes this NavEntryDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NavEntryDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NavEntryDtoCopyWith<NavEntryDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NavEntryDtoCopyWith<$Res> {
  factory $NavEntryDtoCopyWith(
    NavEntryDto value,
    $Res Function(NavEntryDto) then,
  ) = _$NavEntryDtoCopyWithImpl<$Res, NavEntryDto>;
  @useResult
  $Res call({String date, String nav});
}

/// @nodoc
class _$NavEntryDtoCopyWithImpl<$Res, $Val extends NavEntryDto>
    implements $NavEntryDtoCopyWith<$Res> {
  _$NavEntryDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NavEntryDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? date = null, Object? nav = null}) {
    return _then(
      _value.copyWith(
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as String,
            nav: null == nav
                ? _value.nav
                : nav // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NavEntryDtoImplCopyWith<$Res>
    implements $NavEntryDtoCopyWith<$Res> {
  factory _$$NavEntryDtoImplCopyWith(
    _$NavEntryDtoImpl value,
    $Res Function(_$NavEntryDtoImpl) then,
  ) = __$$NavEntryDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String date, String nav});
}

/// @nodoc
class __$$NavEntryDtoImplCopyWithImpl<$Res>
    extends _$NavEntryDtoCopyWithImpl<$Res, _$NavEntryDtoImpl>
    implements _$$NavEntryDtoImplCopyWith<$Res> {
  __$$NavEntryDtoImplCopyWithImpl(
    _$NavEntryDtoImpl _value,
    $Res Function(_$NavEntryDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NavEntryDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? date = null, Object? nav = null}) {
    return _then(
      _$NavEntryDtoImpl(
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as String,
        nav: null == nav
            ? _value.nav
            : nav // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$NavEntryDtoImpl implements _NavEntryDto {
  const _$NavEntryDtoImpl({required this.date, required this.nav});

  factory _$NavEntryDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$NavEntryDtoImplFromJson(json);

  @override
  final String date;
  @override
  final String nav;

  @override
  String toString() {
    return 'NavEntryDto(date: $date, nav: $nav)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NavEntryDtoImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.nav, nav) || other.nav == nav));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, date, nav);

  /// Create a copy of NavEntryDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NavEntryDtoImplCopyWith<_$NavEntryDtoImpl> get copyWith =>
      __$$NavEntryDtoImplCopyWithImpl<_$NavEntryDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NavEntryDtoImplToJson(this);
  }
}

abstract class _NavEntryDto implements NavEntryDto {
  const factory _NavEntryDto({
    required final String date,
    required final String nav,
  }) = _$NavEntryDtoImpl;

  factory _NavEntryDto.fromJson(Map<String, dynamic> json) =
      _$NavEntryDtoImpl.fromJson;

  @override
  String get date;
  @override
  String get nav;

  /// Create a copy of NavEntryDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NavEntryDtoImplCopyWith<_$NavEntryDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SchemeMetaDto _$SchemeMetaDtoFromJson(Map<String, dynamic> json) {
  return _SchemeMetaDto.fromJson(json);
}

/// @nodoc
mixin _$SchemeMetaDto {
  @JsonKey(name: 'fund_house')
  String get fundHouse => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheme_type')
  String get schemeType => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheme_category')
  String get schemeCategory => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheme_code', fromJson: _schemeCodeFromJson)
  String get schemeCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheme_name')
  String get schemeName => throw _privateConstructorUsedError;

  /// Serializes this SchemeMetaDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SchemeMetaDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SchemeMetaDtoCopyWith<SchemeMetaDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SchemeMetaDtoCopyWith<$Res> {
  factory $SchemeMetaDtoCopyWith(
    SchemeMetaDto value,
    $Res Function(SchemeMetaDto) then,
  ) = _$SchemeMetaDtoCopyWithImpl<$Res, SchemeMetaDto>;
  @useResult
  $Res call({
    @JsonKey(name: 'fund_house') String fundHouse,
    @JsonKey(name: 'scheme_type') String schemeType,
    @JsonKey(name: 'scheme_category') String schemeCategory,
    @JsonKey(name: 'scheme_code', fromJson: _schemeCodeFromJson)
    String schemeCode,
    @JsonKey(name: 'scheme_name') String schemeName,
  });
}

/// @nodoc
class _$SchemeMetaDtoCopyWithImpl<$Res, $Val extends SchemeMetaDto>
    implements $SchemeMetaDtoCopyWith<$Res> {
  _$SchemeMetaDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SchemeMetaDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fundHouse = null,
    Object? schemeType = null,
    Object? schemeCategory = null,
    Object? schemeCode = null,
    Object? schemeName = null,
  }) {
    return _then(
      _value.copyWith(
            fundHouse: null == fundHouse
                ? _value.fundHouse
                : fundHouse // ignore: cast_nullable_to_non_nullable
                      as String,
            schemeType: null == schemeType
                ? _value.schemeType
                : schemeType // ignore: cast_nullable_to_non_nullable
                      as String,
            schemeCategory: null == schemeCategory
                ? _value.schemeCategory
                : schemeCategory // ignore: cast_nullable_to_non_nullable
                      as String,
            schemeCode: null == schemeCode
                ? _value.schemeCode
                : schemeCode // ignore: cast_nullable_to_non_nullable
                      as String,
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
abstract class _$$SchemeMetaDtoImplCopyWith<$Res>
    implements $SchemeMetaDtoCopyWith<$Res> {
  factory _$$SchemeMetaDtoImplCopyWith(
    _$SchemeMetaDtoImpl value,
    $Res Function(_$SchemeMetaDtoImpl) then,
  ) = __$$SchemeMetaDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'fund_house') String fundHouse,
    @JsonKey(name: 'scheme_type') String schemeType,
    @JsonKey(name: 'scheme_category') String schemeCategory,
    @JsonKey(name: 'scheme_code', fromJson: _schemeCodeFromJson)
    String schemeCode,
    @JsonKey(name: 'scheme_name') String schemeName,
  });
}

/// @nodoc
class __$$SchemeMetaDtoImplCopyWithImpl<$Res>
    extends _$SchemeMetaDtoCopyWithImpl<$Res, _$SchemeMetaDtoImpl>
    implements _$$SchemeMetaDtoImplCopyWith<$Res> {
  __$$SchemeMetaDtoImplCopyWithImpl(
    _$SchemeMetaDtoImpl _value,
    $Res Function(_$SchemeMetaDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SchemeMetaDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fundHouse = null,
    Object? schemeType = null,
    Object? schemeCategory = null,
    Object? schemeCode = null,
    Object? schemeName = null,
  }) {
    return _then(
      _$SchemeMetaDtoImpl(
        fundHouse: null == fundHouse
            ? _value.fundHouse
            : fundHouse // ignore: cast_nullable_to_non_nullable
                  as String,
        schemeType: null == schemeType
            ? _value.schemeType
            : schemeType // ignore: cast_nullable_to_non_nullable
                  as String,
        schemeCategory: null == schemeCategory
            ? _value.schemeCategory
            : schemeCategory // ignore: cast_nullable_to_non_nullable
                  as String,
        schemeCode: null == schemeCode
            ? _value.schemeCode
            : schemeCode // ignore: cast_nullable_to_non_nullable
                  as String,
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
class _$SchemeMetaDtoImpl implements _SchemeMetaDto {
  const _$SchemeMetaDtoImpl({
    @JsonKey(name: 'fund_house') this.fundHouse = '',
    @JsonKey(name: 'scheme_type') this.schemeType = '',
    @JsonKey(name: 'scheme_category') this.schemeCategory = '',
    @JsonKey(name: 'scheme_code', fromJson: _schemeCodeFromJson)
    this.schemeCode = '',
    @JsonKey(name: 'scheme_name') this.schemeName = '',
  });

  factory _$SchemeMetaDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$SchemeMetaDtoImplFromJson(json);

  @override
  @JsonKey(name: 'fund_house')
  final String fundHouse;
  @override
  @JsonKey(name: 'scheme_type')
  final String schemeType;
  @override
  @JsonKey(name: 'scheme_category')
  final String schemeCategory;
  @override
  @JsonKey(name: 'scheme_code', fromJson: _schemeCodeFromJson)
  final String schemeCode;
  @override
  @JsonKey(name: 'scheme_name')
  final String schemeName;

  @override
  String toString() {
    return 'SchemeMetaDto(fundHouse: $fundHouse, schemeType: $schemeType, schemeCategory: $schemeCategory, schemeCode: $schemeCode, schemeName: $schemeName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SchemeMetaDtoImpl &&
            (identical(other.fundHouse, fundHouse) ||
                other.fundHouse == fundHouse) &&
            (identical(other.schemeType, schemeType) ||
                other.schemeType == schemeType) &&
            (identical(other.schemeCategory, schemeCategory) ||
                other.schemeCategory == schemeCategory) &&
            (identical(other.schemeCode, schemeCode) ||
                other.schemeCode == schemeCode) &&
            (identical(other.schemeName, schemeName) ||
                other.schemeName == schemeName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    fundHouse,
    schemeType,
    schemeCategory,
    schemeCode,
    schemeName,
  );

  /// Create a copy of SchemeMetaDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SchemeMetaDtoImplCopyWith<_$SchemeMetaDtoImpl> get copyWith =>
      __$$SchemeMetaDtoImplCopyWithImpl<_$SchemeMetaDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SchemeMetaDtoImplToJson(this);
  }
}

abstract class _SchemeMetaDto implements SchemeMetaDto {
  const factory _SchemeMetaDto({
    @JsonKey(name: 'fund_house') final String fundHouse,
    @JsonKey(name: 'scheme_type') final String schemeType,
    @JsonKey(name: 'scheme_category') final String schemeCategory,
    @JsonKey(name: 'scheme_code', fromJson: _schemeCodeFromJson)
    final String schemeCode,
    @JsonKey(name: 'scheme_name') final String schemeName,
  }) = _$SchemeMetaDtoImpl;

  factory _SchemeMetaDto.fromJson(Map<String, dynamic> json) =
      _$SchemeMetaDtoImpl.fromJson;

  @override
  @JsonKey(name: 'fund_house')
  String get fundHouse;
  @override
  @JsonKey(name: 'scheme_type')
  String get schemeType;
  @override
  @JsonKey(name: 'scheme_category')
  String get schemeCategory;
  @override
  @JsonKey(name: 'scheme_code', fromJson: _schemeCodeFromJson)
  String get schemeCode;
  @override
  @JsonKey(name: 'scheme_name')
  String get schemeName;

  /// Create a copy of SchemeMetaDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SchemeMetaDtoImplCopyWith<_$SchemeMetaDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SchemeDetailDto _$SchemeDetailDtoFromJson(Map<String, dynamic> json) {
  return _SchemeDetailDto.fromJson(json);
}

/// @nodoc
mixin _$SchemeDetailDto {
  SchemeMetaDto get meta => throw _privateConstructorUsedError;
  List<NavEntryDto> get data => throw _privateConstructorUsedError;

  /// Serializes this SchemeDetailDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SchemeDetailDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SchemeDetailDtoCopyWith<SchemeDetailDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SchemeDetailDtoCopyWith<$Res> {
  factory $SchemeDetailDtoCopyWith(
    SchemeDetailDto value,
    $Res Function(SchemeDetailDto) then,
  ) = _$SchemeDetailDtoCopyWithImpl<$Res, SchemeDetailDto>;
  @useResult
  $Res call({SchemeMetaDto meta, List<NavEntryDto> data});

  $SchemeMetaDtoCopyWith<$Res> get meta;
}

/// @nodoc
class _$SchemeDetailDtoCopyWithImpl<$Res, $Val extends SchemeDetailDto>
    implements $SchemeDetailDtoCopyWith<$Res> {
  _$SchemeDetailDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SchemeDetailDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? meta = null, Object? data = null}) {
    return _then(
      _value.copyWith(
            meta: null == meta
                ? _value.meta
                : meta // ignore: cast_nullable_to_non_nullable
                      as SchemeMetaDto,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<NavEntryDto>,
          )
          as $Val,
    );
  }

  /// Create a copy of SchemeDetailDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SchemeMetaDtoCopyWith<$Res> get meta {
    return $SchemeMetaDtoCopyWith<$Res>(_value.meta, (value) {
      return _then(_value.copyWith(meta: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SchemeDetailDtoImplCopyWith<$Res>
    implements $SchemeDetailDtoCopyWith<$Res> {
  factory _$$SchemeDetailDtoImplCopyWith(
    _$SchemeDetailDtoImpl value,
    $Res Function(_$SchemeDetailDtoImpl) then,
  ) = __$$SchemeDetailDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({SchemeMetaDto meta, List<NavEntryDto> data});

  @override
  $SchemeMetaDtoCopyWith<$Res> get meta;
}

/// @nodoc
class __$$SchemeDetailDtoImplCopyWithImpl<$Res>
    extends _$SchemeDetailDtoCopyWithImpl<$Res, _$SchemeDetailDtoImpl>
    implements _$$SchemeDetailDtoImplCopyWith<$Res> {
  __$$SchemeDetailDtoImplCopyWithImpl(
    _$SchemeDetailDtoImpl _value,
    $Res Function(_$SchemeDetailDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SchemeDetailDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? meta = null, Object? data = null}) {
    return _then(
      _$SchemeDetailDtoImpl(
        meta: null == meta
            ? _value.meta
            : meta // ignore: cast_nullable_to_non_nullable
                  as SchemeMetaDto,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<NavEntryDto>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SchemeDetailDtoImpl implements _SchemeDetailDto {
  const _$SchemeDetailDtoImpl({
    required this.meta,
    required final List<NavEntryDto> data,
  }) : _data = data;

  factory _$SchemeDetailDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$SchemeDetailDtoImplFromJson(json);

  @override
  final SchemeMetaDto meta;
  final List<NavEntryDto> _data;
  @override
  List<NavEntryDto> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'SchemeDetailDto(meta: $meta, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SchemeDetailDtoImpl &&
            (identical(other.meta, meta) || other.meta == meta) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    meta,
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of SchemeDetailDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SchemeDetailDtoImplCopyWith<_$SchemeDetailDtoImpl> get copyWith =>
      __$$SchemeDetailDtoImplCopyWithImpl<_$SchemeDetailDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SchemeDetailDtoImplToJson(this);
  }
}

abstract class _SchemeDetailDto implements SchemeDetailDto {
  const factory _SchemeDetailDto({
    required final SchemeMetaDto meta,
    required final List<NavEntryDto> data,
  }) = _$SchemeDetailDtoImpl;

  factory _SchemeDetailDto.fromJson(Map<String, dynamic> json) =
      _$SchemeDetailDtoImpl.fromJson;

  @override
  SchemeMetaDto get meta;
  @override
  List<NavEntryDto> get data;

  /// Create a copy of SchemeDetailDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SchemeDetailDtoImplCopyWith<_$SchemeDetailDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
