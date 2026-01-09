import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test_task/core/di/injection.dart';
import 'package:flutter_test_task/feature/presentation/prompt/bloc/generation_bloc.dart';
import 'package:flutter_test_task/feature/presentation/prompt/cubit/promprt_cubit.dart';
import 'package:flutter_test_task/feature/presentation/prompt/screens/prompt_screen.dart';
import 'package:flutter_test_task/feature/presentation/prompt/screens/result_screen.dart';
import 'package:logger/logger.dart';

var logger = Logger(
  printer: PrettyPrinter(
    methodCount: 2,
    errorMethodCount: 8,
    lineLength: 50,
    colors: false,
    printEmojis: true,
    dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
  ),
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies('dev');
  log("injection init");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => PromptCubit()),
        BlocProvider(create: (_) => GenerationBloc()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(414, 896),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp(
            title: 'Test Task',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              primarySwatch: Colors.indigo,
              visualDensity: VisualDensity.adaptivePlatformDensity,
            ),
            routes: {
              '/': (_) => const PromptScreen(),
              '/result': (_) => const ResultScreen(),
            },
          );
        },
      ),
    );
  }
}
