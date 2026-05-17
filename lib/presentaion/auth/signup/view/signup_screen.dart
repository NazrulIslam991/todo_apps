import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/resources/constant/color_manager.dart';
import '../../../../core/resources/constant/style_manager.dart';
import '../../../../core/resources/constant/validator.dart';
import '../../../../core/resources/utils/utils.dart';
import '../../../../core/routes/route_name.dart';
import '../../../widgets/custom_elevated_btn.dart';
import '../../../widgets/custom_text_input_field.dart';
import '../view_model/signup_viewmodel.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool _isPasswordVisible = false;

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final signupState = ref.watch(signupViewModelProvider);
    final isLoading = signupState is AsyncLoading;

    return Scaffold(
      backgroundColor: ColorManager.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 40.h),
                Text(
                  "Create Account",
                  style: getBoldStyle32_700(color: ColorManager.textDark),
                ),
                SizedBox(height: 4.h),
                Text(
                  "Sign up to get started on your journey",
                  style: getRegularStyle16_400(color: ColorManager.black300),
                ),
                SizedBox(height: 32.h),

                // --- Full Name Field ---
                Text(
                  "Full Name",
                  style: getRegularStyle16_400(color: ColorManager.black300),
                ),
                SizedBox(height: 8.h),
                CustomTextField(
                  controller: nameController,
                  hintText: "Enter your full name",
                  prefixIcon: Icons.person_outline,
                  keyboardType: TextInputType.name,
                  validator: ValidationManager.validateName,
                ),

                SizedBox(height: 20.h),

                // --- Email Field ---
                Text(
                  "Email Address",
                  style: getRegularStyle16_400(color: ColorManager.black300),
                ),
                SizedBox(height: 8.h),
                CustomTextField(
                  controller: emailController,
                  hintText: "Enter your email",
                  prefixIcon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  validator: ValidationManager.validateEmail,
                ),

                SizedBox(height: 20.h),

                // --- Password Field ---
                Text(
                  "Password",
                  style: getRegularStyle16_400(color: ColorManager.black300),
                ),
                SizedBox(height: 8.h),
                CustomTextField(
                  controller: passwordController,
                  hintText: "Enter your password",
                  prefixIcon: Icons.lock_outline,
                  obscureText: !_isPasswordVisible,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                      size: 20.sp,
                      color: Colors.grey,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),
                  validator: ValidationManager.validatePassword,
                ),

                SizedBox(height: 32.h),

                isLoading
                    ? Center(child: CircularProgressIndicator())
                    : CustomElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            ref
                                .read(signupViewModelProvider.notifier)
                                .signUp(
                                  email: emailController.text.trim(),
                                  password: passwordController.text.trim(),
                                  name: nameController.text.trim(),
                                  onSuccess: () {
                                    Utils.showToast(
                                      message: "Account Created Successfully!",
                                      backgroundColor: ColorManager.green500,
                                      textColor: ColorManager.white,
                                    );
                                    // Navigate to home
                                    Navigator.pushReplacementNamed(
                                      context,
                                      RouteName.signInScreen,
                                    );
                                  },
                                  onError: (error) {
                                    Utils.showToast(
                                      message: error,
                                      backgroundColor: ColorManager.errorColor,
                                      textColor: ColorManager.white,
                                    );
                                  },
                                );
                          }
                        },
                        text: 'Sign Up',
                      ),

                SizedBox(height: 32.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account? ",
                      style: TextStyle(color: Colors.grey, fontSize: 14.sp),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, RouteName.signInScreen);
                      },
                      child: Text(
                        "Sign In",
                        style: getSemiBoldStyle14_600(
                          color: ColorManager.primary,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
