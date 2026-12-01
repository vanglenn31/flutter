import 'package:my_first_app/sitesync/features/authentication/services/auth_service.dart';

class AuthController {
  final AuthService _authService;

  AuthController({AuthService? authService})
      : _authService = authService ?? AuthService();

  // LOGIN
  Future<String?> login(String email, String password) async {
  if (email.trim().isEmpty) {
    return 'Please enter your email address.';
  }

  if (password.isEmpty) {
    return 'Please enter your password.';
  }

  if (!email.contains('@') || !email.contains('.')) {
    return 'Please enter a valid email address.';
  }

  return await _authService.login(
    email.trim(),
    password,
  );
}

  // REGISTRATION VALIDATION
  String? validateRegistration({
  required String firstName,
  required String middleInitial,
  required String lastName,
  required String companyName,
  required String email,
  required String password,
  required String confirmPassword,
}) {
  if (firstName.trim().isEmpty ||
      middleInitial.trim().isEmpty ||
      lastName.trim().isEmpty ||
      companyName.trim().isEmpty ||
      email.trim().isEmpty ||
      password.isEmpty ||
      confirmPassword.isEmpty) {
    return 'Please complete all fields.';
  }

  if (!email.contains('@') || !email.contains('.')) {
    return 'Please enter a valid email address.';
  }

  if (password.length < 6) {
    return 'Password must be at least 6 characters.';
  }

  if (password != confirmPassword) {
    return 'Passwords do not match.';
  }

  return null;
}

  Future<String?> register({
    required String firstName,
    required String middleInitial,
    required String lastName,
    required String companyName,
    required String email,
    required String password,
  }) async {
    return await _authService.register(
      firstName: firstName.trim(),
      middleInitial: middleInitial.trim(),
      lastName: lastName.trim(),
      companyName: companyName.trim(),
      email: email.trim(),
      password: password,
    );
  }
}