import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test_task/feature/presentation/prompt/cubit/promprt_cubit.dart';
import '../bloc/generation_bloc.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key});
  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen>
    with SingleTickerProviderStateMixin {
  late final GenerationBloc genBloc;
  late AnimationController _appearController;

  @override
  void initState() {
    super.initState();
    genBloc = context.read<GenerationBloc>();
    _appearController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // get prompt passed or stored
      final arg = ModalRoute.of(context)!.settings.arguments;
      final prompt = arg is String ? arg : context.read<PromptCubit>().state;
      genBloc.add(GenerateRequested(prompt: prompt));
    });
  }

  @override
  void dispose() {
    _appearController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final promptText = context.watch<PromptCubit>().state;
    return Scaffold(
      appBar: AppBar(title: const Text('Result')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocConsumer<GenerationBloc, GenerationState>(
          listener: (context, state) {
            if (state is GenerationSuccess) {
              _appearController.forward(from: 0.0);
            }
          },
          builder: (context, state) {
            if (state is GenerationLoading || state is GenerationInitial) {
              return _buildLoading();
            } else if (state is GenerationFailure) {
              return _buildError(state.message);
            } else if (state is GenerationSuccess) {
              return _buildSuccess(state.imagePath);
            }
            return const SizedBox.shrink();
          },
        ),
      ),
      bottomNavigationBar: _buildBottomBar(promptText),
    );
  }

  Widget _buildLoading() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          CircularProgressIndicator(),
          SizedBox(height: 12),
          Text('Generating…', style: TextStyle(fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildError(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Error: $message', textAlign: TextAlign.center),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () =>
                context.read<GenerationBloc>().add(RetryRequested()),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccess(String imagePath) {
    return FadeTransition(
      opacity: _appearController.drive(CurveTween(curve: Curves.easeIn)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Prompt:', style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 6),
          Text(
            context.read<PromptCubit>().state,
            style: const TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Center(child: Image.asset(imagePath, fit: BoxFit.contain)),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar(String promptText) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  // Try another: re-trigger generation with same prompt
                  context.read<GenerationBloc>().add(
                    GenerateRequested(prompt: promptText),
                  );
                },
                child: const Text('Try another'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(
                    context,
                  ).pop(); // return to prompt screen (prompt kept by PromptCubit)
                },
                child: const Text('New prompt'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
