// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'scheme_detail_dto.freezed.dart';
part 'scheme_detail_dto.g.dart';

// scheme_code can come back as int or String from the API.
String _schemeCodeFromJson(dynamic value) => value?.toString() ?? '';

@freezed
class NavEntryDto with _$NavEntryDto {
  const factory NavEntryDto({required String date, required String nav}) =
      _NavEntryDto;

  factory NavEntryDto.fromJson(Map<String, dynamic> json) =>
      _$NavEntryDtoFromJson(json);
}

@freezed
class SchemeMetaDto with _$SchemeMetaDto {
  const factory SchemeMetaDto({
    @JsonKey(name: 'fund_house') @Default('') String fundHouse,
    @JsonKey(name: 'scheme_type') @Default('') String schemeType,
    @JsonKey(name: 'scheme_category') @Default('') String schemeCategory,
    @JsonKey(name: 'scheme_code', fromJson: _schemeCodeFromJson)
    @Default('')
    String schemeCode,
    @JsonKey(name: 'scheme_name') @Default('') String schemeName,
  }) = _SchemeMetaDto;

  factory SchemeMetaDto.fromJson(Map<String, dynamic> json) =>
      _$SchemeMetaDtoFromJson(json);
}

@freezed
class SchemeDetailDto with _$SchemeDetailDto {
  const factory SchemeDetailDto({
    required SchemeMetaDto meta,
    required List<NavEntryDto> data,
  }) = _SchemeDetailDto;

  factory SchemeDetailDto.fromJson(Map<String, dynamic> json) =>
      _$SchemeDetailDtoFromJson(json);
}
