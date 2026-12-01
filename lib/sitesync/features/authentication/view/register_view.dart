import 'package:flutter/material.dart';
import 'package:my_first_app/sitesync/features/authentication/controller/auth_controller.dart';
import 'package:my_first_app/sitesync/resources/constant/app_colors.dart';



 class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final AuthController _authController = AuthController();

  final _firstNameController = TextEditingController();
  final _middleInitialController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _companyNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _firstNameController.dispose();
    _middleInitialController.dispose();
    _lastNameController.dispose();
    _companyNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();

    super.dispose();
  }

  // Handles registration
  Future<void> _register() async {
  final firstName = _firstNameController.text.trim();
  final middleInitial = _middleInitialController.text.trim();
  final lastName = _lastNameController.text.trim();
  final companyName = _companyNameController.text.trim();
  final email = _emailController.text.trim();
  final password = _passwordController.text;
  final confirmPassword = _confirmPasswordController.text;

  // Validate registration fields
  final validationError = _authController.validateRegistration(
    firstName: firstName,
    middleInitial: middleInitial,
    lastName: lastName,
    companyName: companyName,
    email: email,
    password: password,
    confirmPassword: confirmPassword,
  );

  if (validationError != null) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(validationError)),
    );
    return;
  }

  setState(() {
    _isLoading = true;
  });

  // Register account
  final errorMessage = await _authController.register(
    firstName: firstName,
    middleInitial: middleInitial,
    lastName: lastName,
    companyName: companyName,
    email: email,
    password: password,
  );

  if (!mounted) return;

  setState(() {
    _isLoading = false;
  });

  if (errorMessage == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Account created successfully!'),
      ),
    );

    Navigator.pop(context);
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(errorMessage),
      ),
    );
  }
}

  // Reusable text field
  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    bool obscureText = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Account'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Register your company account',
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 24),

            _buildTextField(
              label: 'First Name',
              controller: _firstNameController,
            ),

            const SizedBox(height: 16),

            _buildTextField(
              label: 'Middle Initial',
              controller: _middleInitialController,
            ),

            const SizedBox(height: 16),

            _buildTextField(
              label: 'Last Name',
              controller: _lastNameController,
            ),

            const SizedBox(height: 16),

            _buildTextField(
              label: 'Company Name',
              controller: _companyNameController,
            ),

            const SizedBox(height: 16),

            _buildTextField(
              label: 'Email Address',
              controller: _emailController,
            ),

            const SizedBox(height: 16),

            _buildTextField(
              label: 'Password',
              controller: _passwordController,
              obscureText: true,
            ),

            const SizedBox(height: 16),

            _buildTextField(
              label: 'Confirm Password',
              controller: _confirmPasswordController,
              obscureText: true,
            ),

            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: _isLoading ? null : _register,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(16),
              ),
              child: _isLoading
                  ? const CircularProgressIndicator(
                      color: Colors.white,
                    )
                  : const Text(
                      'Register',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),

            const SizedBox(height: 12),

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                'Already have an account? Login',
              ),
            ),
          ],
        ),
      ),
    );
  }
}