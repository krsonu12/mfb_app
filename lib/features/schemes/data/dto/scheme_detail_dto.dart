class NavEntryDto {
  final String date;
  final String nav;

  const NavEntryDto({required this.date, required this.nav});

  factory NavEntryDto.fromJson(Map<String, dynamic> json) {
    return NavEntryDto(
      date: json['date'] as String,
      nav: json['nav'] as String,
    );
  }
}

class SchemeMetaDto {
  final String fundHouse;
  final String schemeType;
  final String schemeCategory;
  final String schemeCode;
  final String schemeName;

  const SchemeMetaDto({
    required this.fundHouse,
    required this.schemeType,
    required this.schemeCategory,
    required this.schemeCode,
    required this.schemeName,
  });

  factory SchemeMetaDto.fromJson(Map<String, dynamic> json) {
    return SchemeMetaDto(
      fundHouse: json['fund_house'] as String? ?? '',
      schemeType: json['scheme_type'] as String? ?? '',
      schemeCategory: json['scheme_category'] as String? ?? '',
      schemeCode: json['scheme_code']?.toString() ?? '',
      schemeName: json['scheme_name'] as String? ?? '',
    );
  }
}

class SchemeDetailDto {
  final SchemeMetaDto meta;
  final List<NavEntryDto> data;

  const SchemeDetailDto({required this.meta, required this.data});

  factory SchemeDetailDto.fromJson(Map<String, dynamic> json) {
    final metaJson = json['meta'] as Map<String, dynamic>? ?? {};
    final dataList = json['data'] as List<dynamic>? ?? [];
    return SchemeDetailDto(
      meta: SchemeMetaDto.fromJson(metaJson),
      data: dataList
          .map((e) => NavEntryDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
