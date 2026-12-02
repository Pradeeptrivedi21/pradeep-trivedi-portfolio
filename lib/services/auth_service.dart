import 'package:firebase_auth/firebase_auth.dart';

/// Minimal authenticated administrator representation decoupled from Firebase SDK types.
class AuthAdminUser {
  const AuthAdminUser({
    required this.uid,
    required this.email,
    this.isAdmin = false,
  });

  final String uid;
  final String email;
  final bool isAdmin;
}

/// Contract for administrator authentication.
abstract class AuthService {
  AuthAdminUser? get currentUser;

  Stream<AuthAdminUser?> authStateChanges();

  Future<AuthAdminUser> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<void> signOut();
}

/// Firebase Authentication implementation for administrator login.
class FirebaseAuthService implements AuthService {
  FirebaseAuthService({FirebaseAuth? auth})
      : _auth = auth ?? FirebaseAuth.instance;

  final FirebaseAuth _auth;

  Future<AuthAdminUser?> _mapUserWithClaims(User? user) async {
    if (user == null) return null;
    var isAdmin = false;
    try {
      final tokenResult = await user.getIdTokenResult();
      isAdmin = tokenResult.claims?['admin'] == true;
    } catch (_) {
      isAdmin = false;
    }
    return AuthAdminUser(
      uid: user.uid,
      email: user.email ?? '',
      isAdmin: isAdmin,
    );
  }

  AuthAdminUser? _mapUserSync(User? user) {
    if (user == null) return null;
    return AuthAdminUser(
      uid: user.uid,
      email: user.email ?? '',
    );
  }

  @override
  AuthAdminUser? get currentUser => _mapUserSync(_auth.currentUser);

  @override
  Stream<AuthAdminUser?> authStateChanges() =>
      _auth.authStateChanges().asyncMap(_mapUserWithClaims);

  @override
  Future<AuthAdminUser> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    final mapped = await _mapUserWithClaims(credential.user);
    if (mapped == null) {
      throw StateError('Authentication succeeded without a valid user record.');
    }
    return mapped;
  }

  @override
  Future<void> signOut() => _auth.signOut();
}

/// Safe no-op implementation used when Firebase is not yet configured.
class NoOpAuthService implements AuthService {
  @override
  AuthAdminUser? get currentUser => null;

  @override
  Stream<AuthAdminUser?> authStateChanges() => Stream<AuthAdminUser?>.value(null);

  @override
  Future<AuthAdminUser> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    throw StateError(
      'Firebase Authentication is not configured yet. Link a Firebase project first.',
    );
  }

  @override
  Future<void> signOut() async {}
}
