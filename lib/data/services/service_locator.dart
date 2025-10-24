import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import '../../firebase_options.dart';
import '../../router/app_router.dart';
import '../repositories/auth_repository.dart';
import '../repositories/chat_repository.dart';
import '../repositories/contact_repository.dart';
import '../../logic/cubits/auth/auth_cubit.dart';
import '../../logic/cubits/chat/chat_cubit.dart';

// Create a global GetIt instance for dependency injection
final getIt = GetIt.instance;

/// Initializes all services and dependencies using GetIt service locator
Future<void> setupServiceLocator() async {
  // Ensure Flutter widgets are initialized before running the app
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase with platform-specific options (Android/iOS/Web)
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Register AppRouter as a lazy singleton - created only when first accessed
  getIt.registerLazySingleton(() => AppRouter());

  // Register Firebase services as lazy singletons
  getIt.registerLazySingleton<FirebaseFirestore>(
    () => FirebaseFirestore.instance, // Use existing Firestore instance
  );
  getIt.registerLazySingleton<FirebaseAuth>(
    () => FirebaseAuth.instance, // Use existing Auth instance
  );

  // Register repositories as lazy singletons
  getIt.registerLazySingleton(() => AuthRepository());
  getIt.registerLazySingleton(() => ContactRepository());
  getIt.registerLazySingleton(() => ChatRepository());

  // Register AuthCubit as a lazy singleton with its dependencies
  getIt.registerLazySingleton(
    () => AuthCubit(authRepository: AuthRepository()),
  );

  // Register ChatCubit as a factory (new instance each time) with dependencies
  // Factory is used because ChatCubit needs current user ID which may change
  getIt.registerFactory(
    () => ChatCubit(
      chatRepository: ChatRepository(),
      currentUserId: getIt<FirebaseAuth>().currentUser!.uid,
    ),
  );
}
