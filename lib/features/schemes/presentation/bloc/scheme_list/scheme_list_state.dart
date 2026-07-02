import 'package:equatable/equatable.dart';
import 'package:mfb_app/features/schemes/domain/entities/scheme_entity.dart';

abstract class SchemeListState extends Equatable {
  const SchemeListState();

  @override
  List<Object?> get props => [];
}

class SchemeListInitial extends SchemeListState {
  const SchemeListInitial();
}

class SchemeListLoading extends SchemeListState {
  const SchemeListLoading();
}

class SchemeListLoaded extends SchemeListState {
  /// All schemes fetched so far (grows with each load-more).
  final List<SchemeEntity> allSchemes;

  /// Filtered slice shown in the UI (respects search query).
  final List<SchemeEntity> filteredSchemes;

  final String searchQuery;

  /// The offset to use for the next API call (?offset=N).
  final int nextOffset;

  /// False when the last page returned fewer items than the page size.
  final bool hasMore;

  /// True while a load-more request is in flight.
  final bool isLoadingMore;

  const SchemeListLoaded({
    required this.allSchemes,
    required this.filteredSchemes,
    this.searchQuery = '',
    this.nextOffset = 0,
    this.hasMore = true,
    this.isLoadingMore = false,
  });

  SchemeListLoaded copyWith({
    List<SchemeEntity>? allSchemes,
    List<SchemeEntity>? filteredSchemes,
    String? searchQuery,
    int? nextOffset,
    bool? hasMore,
    bool? isLoadingMore,
  }) {
    return SchemeListLoaded(
      allSchemes: allSchemes ?? this.allSchemes,
      filteredSchemes: filteredSchemes ?? this.filteredSchemes,
      searchQuery: searchQuery ?? this.searchQuery,
      nextOffset: nextOffset ?? this.nextOffset,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [
    allSchemes,
    filteredSchemes,
    searchQuery,
    nextOffset,
    hasMore,
    isLoadingMore,
  ];
}

class SchemeListError extends SchemeListState {
  final String message;

  const SchemeListError({required this.message});

  @override
  List<Object?> get props => [message];
}
