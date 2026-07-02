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
  final List<SchemeEntity> allSchemes;
  final List<SchemeEntity> filteredSchemes;
  final String searchQuery;

  const SchemeListLoaded({
    required this.allSchemes,
    required this.filteredSchemes,
    this.searchQuery = '',
  });

  @override
  List<Object?> get props => [allSchemes, filteredSchemes, searchQuery];
}

class SchemeListError extends SchemeListState {
  final String message;

  const SchemeListError({required this.message});

  @override
  List<Object?> get props => [message];
}
