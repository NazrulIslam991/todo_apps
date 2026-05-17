import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'firebase_options.dart';
import 'core/routes/route_import_path.dart';
import 'core/routes/route_name.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Firebase Initialize
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const ProviderScope(child: MyApp()));
}

/// ************************ MyApp class *******************************
class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ScreenUtilInit(
      /// ********* screen utils code **********
      designSize: Size(360, 820),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'Flutter App',
          debugShowCheckedModeBanner: false,
          onGenerateRoute: AppRouter.getRoute,
          initialRoute: RouteName.splashScreen,
        );
      },
    );
  }
}
