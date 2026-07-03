import 'package:freezed_annotation/freezed_annotation.dart';

part 'scheme_dto.freezed.dart';
part 'scheme_dto.g.dart';

@freezed
class SchemeDto with _$SchemeDto {
  const factory SchemeDto({
    required int schemeCode,
    required String schemeName,
  }) = _SchemeDto;

  factory SchemeDto.fromJson(Map<String, dynamic> json) =>
      _$SchemeDtoFromJson(json);
}
