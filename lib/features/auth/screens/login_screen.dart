// Écran de connexion.
// Affiche le logo, un message de bienvenue et le bouton Google.
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Indique si une connexion est en cours (pour afficher le loader).
  bool _isLoading = false;

  // Message d'erreur à afficher si la connexion échoue.
  String? _errorMessage;

  Future<void> _handleGoogleSignIn() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final user = await AuthService.signInWithGoogle();

    if (!mounted) return;

    setState(() {
      _isLoading = false;
      if (user == null) {
        _errorMessage =
            'La connexion a échoué ou a été annulée. Veuillez réessayer.';
      }
    });
    // Si user != null, main.dart détectera le changement via authStateChanges
    // et redirigera automatiquement vers MainShell.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo / nom de l'application
                const Icon(
                  Icons.cake_rounded,
                  size: 96,
                  color: AppColors.chocolateBrown,
                ),
                const SizedBox(height: 16),
                Text(
                  'Baking Art',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        color: AppColors.chocolateBrown,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  'La pâtisserie dans votre poche',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.mediumGray,
                      ),
                ),
                const SizedBox(height: 48),
                Text(
                  'Bienvenue !',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Connectez-vous pour découvrir nos délicieuses créations.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.mediumGray,
                      ),
                ),
                const SizedBox(height: 32),
                // Bouton Google
                if (_isLoading)
                  const CircularProgressIndicator(
                    color: AppColors.chocolateBrown,
                  )
                else
                  ElevatedButton.icon(
                    onPressed: _handleGoogleSignIn,
                    icon: const Icon(Icons.login),
                    label: const Text('Continuer avec Google'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(56),
                    ),
                  ),
                if (_errorMessage != null) ...[
                  const SizedBox(height: 16),
                  Text(
                    _errorMessage!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: AppColors.strawberryRed),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}