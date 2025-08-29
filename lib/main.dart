import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/config/firebase_config.dart';
import 'data/services/auth_service.dart';
import 'data/services/post_service.dart';
import 'presentation/cubit/auth_cubit.dart';
import 'presentation/cubit/post_cubit.dart';
import 'presentation/pages/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: FirebaseConfig.android, // Use .ios for iOS
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AuthCubit(AuthService()),
        ),
        BlocProvider(
          create: (context) => PostCubit(PostService()),
        ),
      ],
      child: MaterialApp(
        title: 'Artigos Social',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF6200EE),
            secondary: const Color(0xFF03DAC6),
            background: Colors.grey[50]!,
          ),
          appBarTheme: AppBarTheme(
            backgroundColor: const Color(0xFF6200EE),
            foregroundColor: Colors.white,
            elevation: 0,
          ),
          floatingActionButtonTheme: FloatingActionButtonThemeData(
            backgroundColor: const Color(0xFF03DAC6),
            foregroundColor: Colors.white,
          ),
          useMaterial3: true,
        ),
        home: const LoginScreen(),
      ),
    );
  }
}
