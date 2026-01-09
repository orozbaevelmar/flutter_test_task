part of 'generation_bloc.dart';

abstract class GenerationEvent {}

class GenerateRequested extends GenerationEvent {
  final String prompt;
  GenerateRequested({required this.prompt});
}

class RetryRequested extends GenerationEvent {}
