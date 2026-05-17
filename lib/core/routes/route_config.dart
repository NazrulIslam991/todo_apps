part of 'route_import_path.dart';

class AppRouter {
  static Route<dynamic> getRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case RouteName.splashScreen:
        return MaterialPageRoute(builder: (_) => SplashScreen());
      case RouteName.signInScreen:
        return MaterialPageRoute(builder: (_) => SignInScreen());
      case RouteName.signUpScreen:
        return MaterialPageRoute(builder: (_) => SignupScreen());
      case RouteName.forgotPasswordScreen:
        return MaterialPageRoute(builder: (_) => ForgotPasswordScreen());
      case RouteName.navBarScreen:
        return MaterialPageRoute(builder: (_) => NavbarScreen());
      // case RouteName.mapViewScreen:
      //   final args = routeSettings.arguments as Map<String, double>;
      //   return MaterialPageRoute(
      //     builder: (_) => MapViewScreen(lat: args['lat']!, lng: args['lng']!),
      //   );
      default:
        return unDefineRoute();
    }
  }

  static Route<dynamic> unDefineRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        // appBar: AppBar(title: Text(AppString.noRoute)),
        // body: Center(child: Text(AppString.noRoute)),
      ),
    );
  }
}
