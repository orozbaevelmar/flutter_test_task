import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test_task/feature/presentation/prompt/cubit/promprt_cubit.dart';

class PromptScreen extends StatefulWidget {
  const PromptScreen({super.key});
  @override
  State<PromptScreen> createState() => _PromptScreenState();
}

class _PromptScreenState extends State<PromptScreen> {
  late TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    final prompt = context.read<PromptCubit>().state;
    _ctrl = TextEditingController(text: prompt);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _onGenerate() {
    final text = _ctrl.text.trim();
    if (text.isEmpty) return;
    // save prompt
    context.read<PromptCubit>().setPrompt(text);
    // navigate to result and start generation
    Navigator.of(context).pushNamed('/result', arguments: text);
    // generation will be triggered in ResultScreen's init
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Prompt')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const SizedBox(height: 16),
            TextField(
              controller: _ctrl,
              decoration: const InputDecoration(
                hintText: 'Describe what you want to see…',
                border: OutlineInputBorder(),
              ),
              minLines: 3,
              maxLines: 6,
              onChanged: (v) => setState(() {}),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _ctrl.text.trim().isEmpty ? null : _onGenerate,
              child: const SizedBox(
                width: double.infinity,
                child: Center(child: Text('Generate')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
