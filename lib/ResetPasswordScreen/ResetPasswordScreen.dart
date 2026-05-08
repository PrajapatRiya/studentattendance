import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../commonclass/button.dart';
import '../commonclass/color.dart';
import '../commonclass/textfiled.dart';
import '../LoginScreen/Loginscreen.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;

  final _formKey = GlobalKey<FormState>();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _fade = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _resetPassword() {
    if (_formKey.currentState!.validate()) {
      // Logic for updating password in database
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Password Reset Successfully!"),
          backgroundColor: Colors.green,
        ),
      );
      
      // Navigate to Login Screen
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_ios_new, color: AppColors.textDark, size: 20.sp),
        ),
      ),
      body: SafeArea(
        child: FadeTransition(
          opacity: _fade,
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 25.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20.h),
                  
                  // 🛡️ Security Icon
                  Center(
                    child: Container(
                      padding: EdgeInsets.all(25.w),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.security_rounded,
                        color: AppColors.primary,
                        size: 70.sp,
                      ),
                    ),
                  ),
                  
                  SizedBox(height: 40.h),

                  Text(
                    "Create New Password",
                    style: TextStyle(
                      fontSize: 26.sp,
                      fontWeight: FontWeight.w900,
                      color: AppColors.textDark,
                      letterSpacing: -0.5,
                    ),
                  ),
                  
                  SizedBox(height: 10.h),

                  Text(
                    "Your new password must be different from previous used passwords.",
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.grey.shade500,
                      fontWeight: FontWeight.w500,
                      height: 1.5,
                    ),
                  ),

                  SizedBox(height: 40.h),

                  /// NEW PASSWORD FIELD
                  CustomTextField(
                    controller: _newPasswordController,
                    hint: "New Password",
                    icon: Icons.lock_outline_rounded,
                    isPassword: true,
                    validator: (v) {
                      if (v == null || v.isEmpty) return "Enter new password";
                      if (v.length < 6) return "Password must be at least 6 characters";
                      return null;
                    },
                  ),

                  SizedBox(height: 15.h),

                  /// CONFIRM PASSWORD FIELD
                  CustomTextField(
                    controller: _confirmPasswordController,
                    hint: "Confirm Password",
                    icon: Icons.lock_reset_rounded,
                    isPassword: true,
                    validator: (v) {
                      if (v == null || v.isEmpty) return "Confirm your password";
                      if (v != _newPasswordController.text) return "Passwords do not match";
                      return null;
                    },
                  ),

                  SizedBox(height: 50.h),

                  // Reset Button
                  SizedBox(
                    width: double.infinity,
                    child: CustomButton(
                      text: "Reset Password",
                      onTap: _resetPassword,
                    ),
                  ),
                  
                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
