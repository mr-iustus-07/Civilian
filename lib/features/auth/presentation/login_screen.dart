import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/layout/responsive_layout.dart';
import '../../../core/layout/breakpoints.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController =
      TextEditingController();
  final TextEditingController _passwordController =
      TextEditingController();

  bool _isLoading = false;
  bool _obscurePassword = true;

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    // Simulate backend authentication delay
    await Future.delayed(const Duration(seconds: 2));

    setState(() => _isLoading = false);

    // Demo role-based navigation
    if (_emailController.text.contains("officer")) {
      if (!mounted) return;
      context.goNamed("officerDashboard");
    } else {
      if (!mounted) return;
      context.goNamed("citizenHome");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ResponsiveLayout(
        mobile: _buildMobile(context),
        tablet: _buildDesktop(context),
        desktop: _buildDesktop(context),
      ),
    );
  }

  /*
  |--------------------------------------------------------------------------
  | MOBILE LAYOUT
  |--------------------------------------------------------------------------
  */

  Widget _buildMobile(BuildContext context) {
    final padding = Breakpoints.horizontalPadding(context);

    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: padding,
          vertical: 32,
        ),
        child: _buildLoginCard(),
      ),
    );
  }

  /*
  |--------------------------------------------------------------------------
  | DESKTOP LAYOUT
  |--------------------------------------------------------------------------
  */

  Widget _buildDesktop(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            color: AppColors.primary,
            child: const Center(
              child: Text(
                "Civilian\nAI-Driven Civic Intelligence",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: Center(
            child: SizedBox(
              width: 400,
              child: _buildLoginCard(),
            ),
          ),
        ),
      ],
    );
  }

  /*
  |--------------------------------------------------------------------------
  | LOGIN CARD
  |--------------------------------------------------------------------------
  */

  Widget _buildLoginCard() {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Sign In",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 24),

              _buildEmailField(),
              const SizedBox(height: 16),

              _buildPasswordField(),
              const SizedBox(height: 24),

              _buildLoginButton(),
            ],
          ),
        ),
      ),
    );
  }

  /*
  |--------------------------------------------------------------------------
  | EMAIL FIELD
  |--------------------------------------------------------------------------
  */

  Widget _buildEmailField() {
    return TextFormField(
      controller: _emailController,
      keyboardType: TextInputType.emailAddress,
      decoration: const InputDecoration(
        labelText: "Email",
        prefixIcon: Icon(Icons.email_outlined),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Email is required";
        }
        if (!value.contains("@")) {
          return "Enter valid email";
        }
        return null;
      },
    );
  }

  /*
  |--------------------------------------------------------------------------
  | PASSWORD FIELD
  |--------------------------------------------------------------------------
  */

  Widget _buildPasswordField() {
    return TextFormField(
      controller: _passwordController,
      obscureText: _obscurePassword,
      decoration: InputDecoration(
        labelText: "Password",
        prefixIcon: const Icon(Icons.lock_outline),
        suffixIcon: IconButton(
          icon: Icon(
            _obscurePassword
                ? Icons.visibility_off
                : Icons.visibility,
          ),
          onPressed: () {
            setState(() {
              _obscurePassword = !_obscurePassword;
            });
          },
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Password is required";
        }
        if (value.length < 6) {
          return "Minimum 6 characters required";
        }
        return null;
      },
    );
  }

  /*
  |--------------------------------------------------------------------------
  | LOGIN BUTTON
  |--------------------------------------------------------------------------
  */

  Widget _buildLoginButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _isLoading ? null : _login,
        child: _isLoading
            ? const SizedBox(
                height: 18,
                width: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : const Text("Login"),
      ),
    );
  }
}