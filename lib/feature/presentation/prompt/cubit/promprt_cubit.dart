import 'package:flutter_bloc/flutter_bloc.dart';

class PromptCubit extends Cubit<String> {
  PromptCubit() : super('');

  void setPrompt(String value) => emit(value);
}
