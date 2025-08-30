import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

import '../../../cors/routes/routes_name.dart';
import '../../../cors/utils/toast_message.dart';
import '../../../view_models/auth_screen_provider.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<Register> {
  final _formKey = GlobalKey<FormState>();
  final picker = ImagePicker();

  File? _profileImage;

  final _firstNameController = TextEditingController();
  final _lastNameController  = TextEditingController();
  final _dobController       = TextEditingController();
  final _genderController    = TextEditingController();
  final _emailController     = TextEditingController();
  final _passwordController  = TextEditingController();

  String? _selectedGender;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AuthScreenProvider>().getGendersList();
    });
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _dobController.dispose();
    _genderController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final status = await Permission.photos.request();
    if (status.isGranted) {
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        setState(() => _profileImage = File(pickedFile.path));
      }
    } else {
      ToastUtil.showCustomToast(context: context, msg: 'Permission denied');
    }
  }

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      final auth = context.read<AuthScreenProvider>();
      final ok = await auth.registerUser(
        firstName: _firstNameController.text.trim(),
        lastName: _lastNameController.text.trim(),
        dateOfBirth: _dobController.text.trim(),
        gender: _genderController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
        imageFiles: _profileImage,
        context: context,
      );
      if (!mounted) return;
      if (ok) {
        Navigator.pushNamed(context, RouteName.verificationEmailScreen);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final registerProvider = context.watch<AuthScreenProvider>();
    final genders = registerProvider.genders;

    if (_selectedGender == null && _genderController.text.isNotEmpty) {
      _selectedGender = _genderController.text;
    }

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const Color(0xFF21603E),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Logo
                Container(
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
                  child: Image.asset('assets/images/ivy_logo_green.png', height: 90.h),
                ),
                SizedBox(height: 20.h),

                // Avatar
                GestureDetector(
                  onTap: _pickImage,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 50.r,
                    backgroundImage: _profileImage != null ? FileImage(_profileImage!) : null,
                    child: _profileImage == null
                        ? Image.asset('assets/images/profile.png', scale: 0.8)
                        : null,
                  ),
                ),
                SizedBox(height: 20.h),

                // Fields
                _buildField(controller: _firstNameController, hintText: "Vorname",
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 16),

                _buildField(controller: _lastNameController, hintText: "Nachname",
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 16),

                _buildField(
                  controller: _dobController,
                  hintText: "Geburtstag",
                  isDatePicker: true,
                  suffixIcon: Icons.calendar_month,
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 16),

                _buildGenderDropdown(
                  label: "Geschlecht",
                  items: genders,
                  value: _selectedGender,
                  onChanged: (val) {
                    setState(() {
                      _selectedGender = val;
                      _genderController.text = val ?? '';
                    });
                  },
                  validator: (val) => (val == null || val.isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 16),

                _buildField(controller: _emailController, hintText: "Email",
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return 'Required';
                    final email = v.trim();
                    final ok = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email);
                    return ok ? null : 'Invalid email';
                  },
                ),
                const SizedBox(height: 16),

                _buildField(
                  controller: _passwordController,
                  hintText: "Passwort",
                  obscureText: registerProvider.regObscureText,
                  suffixIcon: registerProvider.regObscureText
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  suffixIconOnTap: () => context.read<AuthScreenProvider>().toggleRegObscureText(),
                  validator: (v) => (v == null || v.length < 6) ? 'Min 6 chars' : null,
                ),
                const Spacer(),
                // Submit
                ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
                  child: Text("Jetzt registrieren", style: TextStyle(color: Colors.black)),
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String hintText,
    IconData? icon,
    IconData? suffixIcon,
    TextStyle? hintStyle,
    VoidCallback? suffixIconOnTap,
    bool obscureText = false,
    String? Function(String?)? validator,
    bool isDatePicker = false,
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
        readOnly: isDatePicker,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: hintStyle ?? TextStyle(color: Colors.grey),
          prefixIcon: icon == null ? null : Icon(icon, color: Colors.grey),
          suffixIcon: (suffixIcon != null)
              ? GestureDetector(onTap: suffixIconOnTap, child: Icon(suffixIcon, color: Colors.grey))
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(45.r),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 20.0),
          filled: true,
          fillColor: Colors.white,
        ),
        onTap: isDatePicker
            ? () async {
          FocusScope.of(context).unfocus();
          final selectedDate = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime(1900),
            lastDate: DateTime(2101),
          );
          if (selectedDate != null) {
            setState(() => controller.text = '${selectedDate.toLocal()}'.split(' ')[0]);
          }
        }
            : null,
      ),
    );
  }

  Widget _buildGenderDropdown({
    required String label,
    required List<String> items,
    required String? value,
    required ValueChanged<String?> onChanged,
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
      child: DropdownButtonHideUnderline(
        child: DropdownButtonFormField<String>(
          value: (items.contains(value)) ? value : null,
          menuMaxHeight: 250.h,
          borderRadius: BorderRadius.circular(16.r),
          hint: Text(label, style: TextStyle(color: Colors.grey.shade300)),
          decoration: InputDecoration(
            hintStyle: TextStyle(color: Colors.transparent),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(45.r),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 20.0),
            filled: true,
            fillColor: Colors.white,
          ),
          isExpanded: true,
          icon: const Icon(Icons.arrow_drop_down, color: Colors.grey),
          items: items.map((g) => DropdownMenuItem(value: g, child: Text(g))).toList(),
          onChanged: onChanged,
          validator: validator,
        ),
      ),
    );
  }
}