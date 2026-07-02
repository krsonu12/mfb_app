import 'package:equatable/equatable.dart';
import 'package:mfb_app/features/schemes/domain/entities/scheme_detail_entity.dart';

abstract class SchemeDetailState extends Equatable {
  const SchemeDetailState();

  @override
  List<Object?> get props => [];
}

class SchemeDetailInitial extends SchemeDetailState {
  const SchemeDetailInitial();
}

class SchemeDetailLoading extends SchemeDetailState {
  const SchemeDetailLoading();
}

class SchemeDetailLoaded extends SchemeDetailState {
  final SchemeDetailEntity detail;

  const SchemeDetailLoaded({required this.detail});

  @override
  List<Object?> get props => [detail];
}

class SchemeDetailError extends SchemeDetailState {
  final String message;

  const SchemeDetailError({required this.message});

  @override
  List<Object?> get props => [message];
}
