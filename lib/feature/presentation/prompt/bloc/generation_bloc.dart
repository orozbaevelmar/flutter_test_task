import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test_task/api/mock_api.dart';

part 'generation_event.dart';
part 'generation_state.dart';

class GenerationBloc extends Bloc<GenerationEvent, GenerationState> {
  GenerationBloc() : super(GenerationInitial()) {
    on<GenerateRequested>(_onGenerate);
    on<RetryRequested>(_onRetry);
  }

  String? _currentPrompt;

  Future<void> _onGenerate(
    GenerateRequested event,
    Emitter<GenerationState> emit,
  ) async {
    _currentPrompt = event.prompt;
    emit(GenerationLoading());
    try {
      final result = await MockApi.generate(event.prompt);
      emit(GenerationSuccess(imagePath: result));
    } catch (e) {
      emit(GenerationFailure(message: e.toString()));
    }
  }

  Future<void> _onRetry(
    RetryRequested event,
    Emitter<GenerationState> emit,
  ) async {
    if (_currentPrompt == null) {
      emit(GenerationFailure(message: 'No prompt set'));
      return;
    }
    add(GenerateRequested(prompt: _currentPrompt!));
  }
}
