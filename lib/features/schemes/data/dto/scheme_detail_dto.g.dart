// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scheme_detail_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NavEntryDtoImpl _$$NavEntryDtoImplFromJson(Map<String, dynamic> json) =>
    _$NavEntryDtoImpl(date: json['date'] as String, nav: json['nav'] as String);

Map<String, dynamic> _$$NavEntryDtoImplToJson(_$NavEntryDtoImpl instance) =>
    <String, dynamic>{'date': instance.date, 'nav': instance.nav};

_$SchemeMetaDtoImpl _$$SchemeMetaDtoImplFromJson(Map<String, dynamic> json) =>
    _$SchemeMetaDtoImpl(
      fundHouse: json['fund_house'] as String? ?? '',
      schemeType: json['scheme_type'] as String? ?? '',
      schemeCategory: json['scheme_category'] as String? ?? '',
      schemeCode: json['scheme_code'] == null
          ? ''
          : _schemeCodeFromJson(json['scheme_code']),
      schemeName: json['scheme_name'] as String? ?? '',
    );

Map<String, dynamic> _$$SchemeMetaDtoImplToJson(_$SchemeMetaDtoImpl instance) =>
    <String, dynamic>{
      'fund_house': instance.fundHouse,
      'scheme_type': instance.schemeType,
      'scheme_category': instance.schemeCategory,
      'scheme_code': instance.schemeCode,
      'scheme_name': instance.schemeName,
    };

_$SchemeDetailDtoImpl _$$SchemeDetailDtoImplFromJson(
  Map<String, dynamic> json,
) => _$SchemeDetailDtoImpl(
  meta: SchemeMetaDto.fromJson(json['meta'] as Map<String, dynamic>),
  data: (json['data'] as List<dynamic>)
      .map((e) => NavEntryDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$$SchemeDetailDtoImplToJson(
  _$SchemeDetailDtoImpl instance,
) => <String, dynamic>{'meta': instance.meta, 'data': instance.data};
