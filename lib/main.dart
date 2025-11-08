import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'home_screen.dart';
import 'login_screen.dart';
import 'auth_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize Firebase with explicit options (taken from android/app/google-services.json)
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: 'AIzaSyBxC_4r1O9fcZcYH4mKvCg9sYJAaTvwSSM',
      appId: '1:987517232931:android:bab340e2ae2dce25d24e96',
      messagingSenderId: '987517232931',
      projectId: 'newapp-a6202',
      storageBucket: 'newapp-a6202.firebasestorage.app',
    ),
  );
  runApp(const MentalWellnessJournalApp());
}

class MentalWellnessJournalApp extends StatefulWidget {
  const MentalWellnessJournalApp({super.key});

  @override
  State<MentalWellnessJournalApp> createState() => _MentalWellnessJournalAppState();
}

class _MentalWellnessJournalAppState extends State<MentalWellnessJournalApp> {
  final AuthService _authService = AuthService();
  bool _isLoggedIn = false;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  void _checkLoginStatus() async {
    bool loggedIn = await _authService.isLoggedIn();
    setState(() {
      _isLoggedIn = loggedIn;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mental Wellness Journal',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: _isLoggedIn ? '/home' : '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}
