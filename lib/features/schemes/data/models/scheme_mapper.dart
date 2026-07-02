import '../../domain/entities/scheme_entity.dart';
import '../../domain/entities/scheme_detail_entity.dart';
import '../../domain/entities/nav_entry_entity.dart';
import '../dto/scheme_dto.dart';
import '../dto/scheme_detail_dto.dart';

class SchemeMapper {
  SchemeMapper._();

  static SchemeEntity toEntity(SchemeDto dto) {
    return SchemeEntity(schemeCode: dto.schemeCode, schemeName: dto.schemeName);
  }

  static List<SchemeEntity> toEntityList(List<SchemeDto> dtos) {
    return dtos.map(toEntity).toList();
  }

  static NavEntryEntity navToEntity(NavEntryDto dto) {
    return NavEntryEntity(date: dto.date, nav: dto.nav);
  }

  static SchemeDetailEntity detailToEntity(
    SchemeDetailDto dto,
    int schemeCode,
  ) {
    return SchemeDetailEntity(
      schemeCode: schemeCode,
      schemeName: dto.meta.schemeName,
      navHistory: dto.data.map(navToEntity).toList(),
    );
  }
}
