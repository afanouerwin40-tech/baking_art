// Corps de l'application
// Initialisation Firebase + Google Sign-In, puis écoute de la session.
import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';

import 'core/routing/main_shell.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/screens/login_screen.dart';
import 'firebase_options.dart';
import 'services/auth_service.dart';

Future<void> main() async {
  // Initialisation de Firebase
    // Initialisation de Firebase
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } on FirebaseException catch (e) {
    // Firebase peut déjà être initialisé au niveau natif sur Android
    // (via FirebaseInitProvider ou après un hot restart).
    // Dans ce cas, l'erreur "duplicate-app" n'est pas grave : on continue.
    if (e.code != 'duplicate-app') {
      rethrow;
    }
  }

  // Initialisation de Google Sign-In (obligatoire avant toute connexion)
  await AuthService.initialize();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Baking_art',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      // StreamBuilder écoute les changements de session Firebase.
      // À chaque connexion / déconnexion, il reconstruit l'arbre :
      //   - user == null  → LoginScreen
      //   - user != null  → MainShell
      home: StreamBuilder(
        stream: AuthService.authStateChanges,
        builder: (context, snapshot) {
          // Pendant le chargement initial, on affiche un écran de chargement.
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          // Utilisateur connecté → application principale
          if (snapshot.hasData) {
            return const MainShell();
          }

          // Pas d'utilisateur → écran de connexion
          return const LoginScreen();
        },
      ),
    );
  }
}