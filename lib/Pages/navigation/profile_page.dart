import 'package:farm_guide/constants/colors.dart';
import 'package:farm_guide/constants/textStyle.dart';
import 'package:farm_guide/models/user_model.dart';
import 'package:farm_guide/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  UserModel? currentUser;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  /// get current user
  Future<void> _loadUserData() async {
    try {
      final user = await AuthService().getCurrentUser();
      setState(() {
        currentUser = user;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading user data: ${e.toString()}')),
      );
    }
  }

  /// Sign out method
  Future<void> _signOutButton() async {
    try {
      await AuthService().signOut();
      GoRouter.of(context).go("/signin");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Sign Out Successfully!'),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error signing out: ${e.toString()}'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        title: Text(
          "Profile",
          style: AppTextstyle.title1.copyWith(
            color: AppColors.primaryColor,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Name & Email
            if (isLoading)
              Center(
                child: CircularProgressIndicator(
                  color: AppColors.green1,
                ),
              )
            else if (currentUser != null)
              _buildUserInfo(currentUser!)
            else
              const Text('No user is currently signed in'),
            const SizedBox(height: 30),

            // Profile Menu Options
            _buildMenuItem(Icons.person, "Edit Profile", onTap: () {}),
            _buildMenuItem(Icons.lock, "Change Password", onTap: () {}),
            _buildMenuItem(Icons.notifications, "Notifications", onTap: () {}),
            _buildMenuItem(Icons.help_outline, "Help & Support", onTap: () {}),
            _buildMenuItem(Icons.logout, "Logout",
                onTap: _signOutButton, isLogout: true),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title,
      {VoidCallback? onTap, bool isLogout = false}) {
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon,
          color: isLogout ? Colors.red : AppColors.primaryColor, size: 26),
      title: Text(
        title,
        style: AppTextstyle.body.copyWith(
          color: isLogout ? Colors.red : AppColors.primaryColor,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Icon(Icons.arrow_forward_ios,
          size: 16, color: isLogout ? Colors.red : Colors.grey),
    );
  }

  Widget _buildUserInfo(UserModel user) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          user.name,
          style: AppTextstyle.title1.copyWith(),
        ),
        Text(user.email)
      ],
    );
  }
}
