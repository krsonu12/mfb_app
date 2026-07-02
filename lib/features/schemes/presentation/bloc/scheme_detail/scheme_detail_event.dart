import 'package:equatable/equatable.dart';

abstract class SchemeDetailEvent extends Equatable {
  const SchemeDetailEvent();

  @override
  List<Object?> get props => [];
}

class SchemeDetailFetchRequested extends SchemeDetailEvent {
  final int schemeCode;

  const SchemeDetailFetchRequested(this.schemeCode);

  @override
  List<Object?> get props => [schemeCode];
}
