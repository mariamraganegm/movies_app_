import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app_c20/api/movies_api.dart';
import 'package:movies_app_c20/core/cubit/movies_cubit.dart';
import 'package:movies_app_c20/profile/profile_cubit.dart';
import 'package:movies_app_c20/ui/fireBase/firebase_options.dart';
import 'package:movies_app_c20/ui/fireBase/forget_password_screen.dart';
import 'package:movies_app_c20/ui/fireBase/login_screen.dart';
import 'package:movies_app_c20/ui/fireBase/register_screen.dart';
import 'package:movies_app_c20/ui/home/Home_screen/home_layout.dart';
import 'package:movies_app_c20/ui/onboarding/onboarding_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/utils/resources/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final prefs = await SharedPreferences.getInstance();
  final bool isCompleted = prefs.getBool('isOnboardingSeen') ?? false;

  runApp(MyApp(isCompleted: isCompleted));
}

class MyApp extends StatelessWidget {
  final bool isCompleted;

  const MyApp({super.key, required this.isCompleted});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ProfileCubit>(
          create: (_) => ProfileCubit(),
        ),
        BlocProvider<MoviesCubit>(
          create: (_) => MoviesCubit(MoviesApi())..loadAvailable(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: {
          AppRoutes.onBoardingRouteName: (context) => const OnboardingScreen(),
          AppRoutes.loginRouteName: (context) => const LoginScreen(),
          AppRoutes.registerRouteName: (context) => const RegisterScreen(),
          AppRoutes.forgetPasswordRouteName: (context) =>
          const ForgetPasswordScreen(),
          AppRoutes.homeRouteName: (context) => const HomeLayout(),
        },
        initialRoute: isCompleted
            ? AppRoutes.loginRouteName
            : AppRoutes.onBoardingRouteName,
      ),
    );
  }
}