class SchemeDto {
  final int schemeCode;
  final String schemeName;

  const SchemeDto({required this.schemeCode, required this.schemeName});

  factory SchemeDto.fromJson(Map<String, dynamic> json) {
    return SchemeDto(
      schemeCode: json['schemeCode'] as int,
      schemeName: json['schemeName'] as String,
    );
  }
}
