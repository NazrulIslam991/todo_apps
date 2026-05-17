import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/constant/color_manager.dart';
import 'package:todo/core/resources/utils/utils.dart';
import 'package:todo/core/routes/route_name.dart';

import '../../core/resources/constant/style_manager.dart';
import '../widgets/logout_widget.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final User? user = FirebaseAuth.instance.currentUser;
  bool _isSendingEmail = false;

  final String _femaleDummyImageUrl =
      "https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=500&auto=format&fit=crop";

  Future<void> _sendVerificationEmail() async {
    if (user == null) return;

    setState(() {
      _isSendingEmail = true;
    });

    try {
      await user!.sendEmailVerification();
      if (mounted) {
        Utils.showToast(
          message: "Verification link sent to ${user!.email}!",
          backgroundColor: ColorManager.green500,
          textColor: ColorManager.white,
        );
      }
    } catch (e) {
      if (mounted) {
        Utils.showToast(
          message: "Error: ${e.toString()}",
          backgroundColor: ColorManager.errorColor,
          textColor: ColorManager.white,
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSendingEmail = false;
        });
      }
    }
  }

  Future<void> _reloadUser() async {
    if (user != null) {
      await user!.reload();
      setState(() {});
    }
  }

  void _showLogoutDialog() {
    showCustomDialog(
      context: context,
      title: "Logout Account",
      subtitle: "Are you sure you want to log out of your account?",
      primaryBtnText: "Logout",
      secondaryBtnText: "Cancel",
      isButtonStacked: false,
      onPrimaryPressed: () async {
        Navigator.pop(context);
        await FirebaseAuth.instance.signOut();

        if (mounted) {
          Utils.showToast(
            message: "Logged out successfully!",
            backgroundColor: ColorManager.green500,
            textColor: ColorManager.white,
          );

          Navigator.pushNamedAndRemoveUntil(
            context,
            RouteName.signInScreen,
            (_) => false,
          );
        }
      },
      onSecondaryPressed: () {
        Navigator.pop(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: ColorManager.white,
      appBar: AppBar(
        backgroundColor: ColorManager.white,
        title: Text(
          "Profile",
          style: getSemiBoldStyle18_600(color: ColorManager.textDark),
        ),
        automaticallyImplyLeading: false,
        centerTitle: true,
      ),
      body: currentUser == null
          ? Center(child: Text("No user logged in!"))
          : RefreshIndicator(
              onRefresh: _reloadUser,
              child: ListView(
                physics: AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.all(20.h),
                children: [
                  Center(
                    child: CircleAvatar(
                      radius: 50.r,
                      backgroundColor: Colors.blue.shade100,
                      backgroundImage: NetworkImage(
                        currentUser.photoURL ?? _femaleDummyImageUrl,
                      ),
                    ),
                  ),
                  SizedBox(height: 25.h),

                  _buildProfileTile(
                    icon: Icons.person_outline,
                    title: "Name",
                    value: currentUser.displayName ?? "Not set",
                  ),

                  _buildProfileTile(
                    icon: Icons.email_outlined,
                    title: "Email",
                    value: currentUser.email ?? "Not set",
                  ),

                  _buildProfileTile(
                    icon: Icons.phone_android_outlined,
                    title: "Phone Number",
                    value: currentUser.phoneNumber ?? "Not set",
                  ),

                  _buildProfileTile(
                    icon: Icons.fingerprint,
                    title: "User ID",
                    value: currentUser.uid,
                  ),

                  Divider(height: 40.h),

                  Card(
                    color: currentUser.emailVerified
                        ? Colors.green.shade50
                        : Colors.red.shade50,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(16.h),
                      child: Row(
                        children: [
                          Icon(
                            currentUser.emailVerified
                                ? Icons.verified_user
                                : Icons.gpp_bad,
                            color: currentUser.emailVerified
                                ? Colors.green
                                : Colors.red,
                            size: 30,
                          ),
                          SizedBox(width: 15.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  currentUser.emailVerified
                                      ? "Verified Account"
                                      : "Unverified Account",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: currentUser.emailVerified
                                        ? Colors.green.shade900
                                        : Colors.red.shade900,
                                  ),
                                ),
                                if (!currentUser.emailVerified)
                                  Text(
                                    "Tap 'Verify Now' to get a link in your email.",
                                    style: getRegularStyle14_400(
                                      color: ColorManager.black200,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          if (!currentUser.emailVerified)
                            ElevatedButton(
                              onPressed: _isSendingEmail
                                  ? null
                                  : _sendVerificationEmail,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                                foregroundColor: Colors.white,
                              ),
                              child: _isSendingEmail
                                  ? const SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : Text("Verify Now"),
                            ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 20.h),

                  /// --- Logout Button ---
                  Card(
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      side: BorderSide(color: Colors.red.shade100, width: 1),
                    ),
                    child: ListTile(
                      onTap: _showLogoutDialog,
                      leading: const Icon(
                        Icons.logout_rounded,
                        color: Colors.red,
                      ),
                      title: const Text(
                        "Log Out",
                        style: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  SizedBox(height: 80.h),
                ],
              ),
            ),
    );
  }

  Widget _buildProfileTile({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade200, width: 1),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
        leading: Container(
          padding: EdgeInsets.all(8.r),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.blue, size: 22.sp),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          value,
          style: TextStyle(
            fontSize: 15.sp,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }
}
