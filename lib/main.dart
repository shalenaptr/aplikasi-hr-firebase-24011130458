import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' show ProviderScope;
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'config.dart';
import 'services/fcm_service.dart';

import 'pages/auth/auth_wrapper.dart';
import 'latihan61_provider/cuti_notifier.dart';
import 'latihan63_bloc/app_bloc_observer.dart';
import 'latihan63_bloc/auth_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Inisialisasi Firebase Storage Emulator
  await siapkanStorage();

  // Registrasi handler notifikasi background
  FirebaseMessaging.onBackgroundMessage(fcmBackgroundHandler);

  // Inisialisasi Firebase Cloud Messaging
  await FcmService.instance.init();

  // Inisialisasi Google Sign-In
  await GoogleSignIn.instance.initialize();

  // Inisialisasi Bloc Observer
  Bloc.observer = AppBlocObserver();

  runApp(
    ProviderScope(
      retry: (retryCount, error) => null,
      child: ChangeNotifierProvider(
        create: (_) => CutiNotifier(),
        child: BlocProvider(
          create: (_) => AuthCubit(),
          child: const AplikasiHR(),
        ),
      ),
    ),
  );
}

class AplikasiHR extends StatelessWidget {
  const AplikasiHR({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi HR',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const AuthWrapper(),
    );
  }
}
