import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:lushy/firebase_options.dart';
import 'package:lushy/core/utils/providers.dart';
import 'package:lushy/presentation/shared/responsive_layout.dart';
import 'package:lushy/presentation/mobile/auth/login_page.dart';
import 'package:lushy/presentation/desktop/auth/login_page.dart';
import 'package:lushy/presentation/desktop/creator/dashboard.dart';
import 'package:lushy/presentation/mobile/home/mobile_home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await dotenv.load(fileName: ".env");
  
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint("Firebase initialization failed: $e");
  }

  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lushy',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const AuthWrapper(),
    );
  }
}

class AuthWrapper extends ConsumerWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateChangesProvider);

    return authState.when(
      data: (user) {
        if (user != null) {
          return const MainResponsiveLayout();
        }
        return const AuthResponsiveLayout();
      },
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, stack) => Scaffold(body: Center(child: Text("Error: $e"))),
    );
  }
}

class AuthResponsiveLayout extends StatelessWidget {
  const AuthResponsiveLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveLayout(
      mobile: MobileLoginPage(),
      tablet: MobileLoginPage(),
      desktop: DesktopLoginPage(),
    );
  }
}

class MainResponsiveLayout extends StatelessWidget {
  const MainResponsiveLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveLayout(
      mobile: MobileHomePage(),
      desktop: CreatorDashboard(),
    );
  }
}
