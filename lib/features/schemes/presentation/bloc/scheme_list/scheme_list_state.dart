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
  /// Every scheme fetched from the server so far (unfiltered accumulation).
  final List<SchemeEntity> allSchemes;

  /// What is actually rendered — filtered from [allSchemes] by [searchQuery].
  final List<SchemeEntity> filteredSchemes;

  /// The active search query (empty = no filter).
  final String searchQuery;

  /// Offset for the NEXT server request.
  final int nextOffset;

  /// False once a page comes back with fewer items than the page size.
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
