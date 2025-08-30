import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ivy/cors/themes/app_colors.dart';
import 'package:ivy/cors/utils/toast_message.dart';
import 'package:provider/provider.dart';
import 'package:ivy/cors/routes/routes_name.dart';
import 'package:ivy/view_models/auth_screen_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  Future<void> _login() async {
    if (_formKey.currentState?.validate() ?? false) {
      final email = _emailController.text.trim();
      final password = _passwordController.text;
      setState(() => _isLoading = true);

      final provider = Provider.of<AuthScreenProvider>(
        context,
        listen: false,
      );

      final success = await provider.loginUser(
        email: email,
        password: password,
      );

      setState(() => _isLoading = false);

      if (success) {
        ToastUtil.showCustomToast(msg: "Login Successful!", context: context);
        Navigator.pushReplacementNamed(context, RouteName.parentScreen);
      } else {
        ToastUtil.showCustomToast(msg: "Login Failed. Please try again.", context: context);
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    final loginProvider = context.watch<AuthScreenProvider>();
    return Scaffold(
      backgroundColor: Color(0xffF9F3EB),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Image.asset(
                    'assets/images/ivy_logo.jpeg',
                    height: 200.h,
                  ),
                ),
                const SizedBox(height: 48.0),
                _buildTextField(
                  controller: _emailController,
                  hintText: 'example@gmail.com',
                  icon: Icons.mail_outline,
                  validator: (value) => value == null || value.isEmpty ? 'Enter email' : null,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  controller: _passwordController,
                  hintText: '• • • • • • • • • •',
                  hintStyle: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
                  icon: Icons.lock_outline,
                  obscureText: loginProvider.obscureText,
                  suffixIcon: loginProvider.obscureText ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                  suffixIconOnTap: () => context.read<AuthScreenProvider>().toggleObscureText(),
                  validator: (value) =>value == null || value.isEmpty
                      ? 'Enter password'
                      : null,
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.5,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(45.r),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child:
                        _isLoading
                            ? const CircularProgressIndicator(
                              color: Colors.white,
                            )
                            : const Text(
                              'Anmelden',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Noch kein Konto?',
                      style: TextStyle(fontSize: 16),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pushNamed(context, RouteName.register),
                      child: const Text(
                        'Registrieren',
                        style: TextStyle(
                          fontSize: 16,
                          decoration: TextDecoration.underline,
                          decorationColor: Color(0xFF2E5D3E),
                          decorationStyle: TextDecorationStyle.solid,
                          decorationThickness: 1.5,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2E5D3E),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                const Text('Weiter mit', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildSocialButton(
                      'assets/images/google.png',
                    ),
                    const SizedBox(width: 24),
                    _buildSocialButton(
                      'assets/images/facebook.png',
                    ),
                    const SizedBox(width: 24),
                    _buildSocialButton(
                      'assets/images/twitter.png',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    IconData? suffixIcon,
    TextStyle? hintStyle,
    VoidCallback? suffixIconOnTap,
    bool obscureText = false,
    String? Function(String?)? validator,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(45.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        validator: validator,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: hintStyle ?? TextStyle(color: Colors.grey),
          prefixIcon: Icon(icon, color: Colors.black),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(45.r),
            borderSide: BorderSide.none,
          ),
          contentPadding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 20.0),
          filled: true,
          fillColor: Colors.white,
          suffixIcon: GestureDetector(
            onTap: suffixIconOnTap,
            child: Icon(suffixIcon, color: Colors.black),
          ),
        ),
      ),
    );
  }

  Widget _buildSocialButton(String iconUrl) {
    return GestureDetector(
      onTap: () => debugPrint('Social login tapped'),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Color(0xffF9F3EB),
          shape: BoxShape.circle,
        ),
        child: Image.asset(
          iconUrl,
          width: 40,
          height: 40,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
