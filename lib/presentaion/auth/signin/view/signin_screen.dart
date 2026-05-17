import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/constant/color_manager.dart';
import 'package:todo/core/resources/constant/style_manager.dart';
import 'package:todo/core/resources/utils/utils.dart';

import '../../../../core/resources/constant/validator.dart';
import '../../../../core/routes/route_name.dart';
import '../../../widgets/custom_elevated_btn.dart';
import '../../../widgets/custom_text_input_field.dart';
import '../viewmodel/signin_viewmodel.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final signinState = ref.watch(signinViewModelProvider);
    final isLoading = signinState is AsyncLoading;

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
                SizedBox(height: 60.h),
                Text(
                  "Welcome Back!",
                  style: getBoldStyle32_700(color: ColorManager.textDark),
                ),
                SizedBox(height: 4.h),
                Text(
                  "Sign in to continue your journey",
                  style: getRegularStyle16_400(color: ColorManager.black300),
                ),
                SizedBox(height: 48.h),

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

                SizedBox(height: 24.h),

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
                SizedBox(height: 10.h),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        RouteName.forgotPasswordScreen,
                      );
                    },
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size(50.w, 30.h),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(
                      "Forgot Password?",
                      style: getSemiBoldStyle14_600(
                        color: ColorManager.primary,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 22.h),

                isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : CustomElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            ref
                                .read(signinViewModelProvider.notifier)
                                .signIn(
                                  email: emailController.text.trim(),
                                  password: passwordController.text.trim(),
                                  onSuccess: () {
                                    Utils.showToast(
                                      message: "Login Successful!",
                                      backgroundColor: ColorManager.green500,
                                      textColor: ColorManager.white,
                                    );
                                    // Login successful, Navigate to Home Screen
                                    Navigator.pushReplacementNamed(
                                      context,
                                      RouteName.navBarScreen,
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
                        text: 'Sign In',
                      ),

                SizedBox(height: 40.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account? ",
                      style: TextStyle(color: Colors.grey, fontSize: 14.sp),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, RouteName.signUpScreen);
                      },
                      child: Text(
                        "Sign Up",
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
