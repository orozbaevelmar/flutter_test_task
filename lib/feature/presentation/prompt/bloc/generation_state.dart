part of 'generation_bloc.dart';

abstract class GenerationState extends Equatable {
  @override
  List<Object?> get props => [];
}

class GenerationInitial extends GenerationState {}

class GenerationLoading extends GenerationState {}

class GenerationSuccess extends GenerationState {
  final String imagePath;
  GenerationSuccess({required this.imagePath});
  @override
  List<Object?> get props => [imagePath];
}

class GenerationFailure extends GenerationState {
  final String message;
  GenerationFailure({required this.message});
  @override
  List<Object?> get props => [message];
}
