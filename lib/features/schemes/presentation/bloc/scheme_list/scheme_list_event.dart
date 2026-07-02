import 'package:equatable/equatable.dart';

abstract class SchemeListEvent extends Equatable {
  const SchemeListEvent();

  @override
  List<Object?> get props => [];
}

class SchemeListFetchRequested extends SchemeListEvent {
  const SchemeListFetchRequested();
}

class SchemeListSearchChanged extends SchemeListEvent {
  final String query;

  const SchemeListSearchChanged(this.query);

  @override
  List<Object?> get props => [query];
}

/// Fired when the user scrolls near the bottom of the list.
class SchemeListLoadMoreRequested extends SchemeListEvent {
  const SchemeListLoadMoreRequested();
}
