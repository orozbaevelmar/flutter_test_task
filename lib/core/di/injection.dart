import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart' as injectable;
import 'package:flutter_test_task/core/di/injection.config.dart';

final getIt = GetIt.instance;

@injectable.InjectableInit(
  initializerName: r'$initGetIt',
  preferRelativeImports: true,
  asExtension: false,
)
Future<void> configureDependencies(String env) async {
  await $initGetIt(getIt, environment: env);
}
