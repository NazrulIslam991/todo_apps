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
import '../viewmodel/forgot_password_viewmodel.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final forgotState = ref.watch(forgotPasswordViewModelProvider);
    final isLoading = forgotState is AsyncLoading;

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
                  "Forgot Password?",
                  style: getBoldStyle32_700(color: ColorManager.textDark),
                ),
                SizedBox(height: 4.h),
                Text(
                  "Enter your email to reset your password",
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

                isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : CustomElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            ref
                                .read(forgotPasswordViewModelProvider.notifier)
                                .sendResetEmail(
                                  email: emailController.text.trim(),
                                  onSuccess: () {
                                    Utils.showToast(
                                      message:
                                          "Password reset link sent to your email!",
                                      backgroundColor: ColorManager.green500,
                                      textColor: ColorManager.white,
                                    );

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
                        text: 'Send',
                      ),

                SizedBox(height: 20.h),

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
