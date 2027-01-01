// Service d'authentification.
// Encapsule Firebase Authentication et Google Sign-In (API 7.x).
// Les écrans ne doivent jamais appeler Firebase directement.
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  AuthService._();

  // Instance unique de Firebase Authentication.
  static final FirebaseAuth _auth = FirebaseAuth.instance;

  // Instance unique de Google Sign-In (singleton en 7.x).
  static final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  // Indique si l'initialisation de Google Sign-In a déjà été faite.
  static bool _isInitialized = false;

  // Initialise Google Sign-In. À appeler une seule fois avant toute
  // utilisation (obligatoire en 7.x).
  static Future<void> initialize() async {
    if (_isInitialized) return;
    await _googleSignIn.initialize(
      serverClientId:
          '708218973575-5fs19ppgoi8pprh9avqfdtknvechng19.apps.googleusercontent.com',
    );
    _isInitialized = true;
  }

  // Retourne l'utilisateur Firebase actuellement connecté,
  // ou null si aucune session n'est active.
  static User? get currentUser => _auth.currentUser;

  // Flux qui notifie chaque changement de session (connexion, déconnexion).
  // Utilisé par main.dart pour rediriger automatiquement.
  static Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Connexion via Google.
  // Retourne l'utilisateur connecté, ou null si l'utilisateur annule
  // ou si une erreur survient.
  static Future<User?> signInWithGoogle() async {
    try {
      // S'assure que Google Sign-In est initialisé.
      await initialize();

      // Ouvre la fenêtre de sélection de compte Google.
      // En 7.x, authenticate() remplace signIn().
      final GoogleSignInAccount googleUser =
          await _googleSignIn.authenticate();

      // Récupère l'idToken (le seul token fourni par authenticate()).
      final GoogleSignInAuthentication googleAuth =
          googleUser.authentication;
      final String? idToken = googleAuth.idToken;

      // Pour Firebase, seul l'idToken est nécessaire.
      // L'accessToken (pour les API Google) n'est pas requis ici.
      final credential = GoogleAuthProvider.credential(
        idToken: idToken,
      );

      // Connecte l'utilisateur à Firebase avec ce credential.
      // Si le compte n'existe pas encore, Firebase le crée automatiquement.
      final UserCredential userCredential =
          await _auth.signInWithCredential(credential);

      return userCredential.user;
    } catch (e) {
      // En cas d'erreur (annulation, réseau, configuration, etc.),
      // on retourne null. L'écran de login affichera un message générique.
      return null;
    }
  }

  // Déconnexion complète : Google puis Firebase.
  static Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }
}