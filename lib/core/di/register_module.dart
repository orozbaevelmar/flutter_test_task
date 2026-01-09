// @module
// abstract class RegisterModule {
//   @factoryMethod
//   Dio get dioClient => Dio();

//   @preResolve
//   Future<SharedPreferences> get prefs => SharedPreferences.getInstance();

//   @factoryMethod
//   InternetConnectionChecker get connectionChecker =>
//       InternetConnectionChecker.instance;

//   @Named(ApiConstants.unAuthenticatedConsumer)
//   @lazySingleton
//   ApiConsumer get mainApiConsumer => DioConsumer(
//         dioClient: getIt<Dio>(),
//         appConfig: getIt<AppFlavorConfig>(),
//         interceptor: getIt<UnAuthInterceptor>(),
//       );

//   @Named(ApiConstants.authenticatedConsumer)
//   @lazySingleton
//   ApiConsumer get authenticatedApiConsumer => DioConsumer(
//         dioClient: getIt<Dio>(),
//         appConfig: getIt<AppFlavorConfig>(),
//         interceptor: getIt<AuthInterceptor>(),
//       );
// }
