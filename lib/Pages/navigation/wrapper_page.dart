import 'package:farm_guide/Pages/auth/signin_page.dart';
import 'package:farm_guide/Pages/navigation/main_page.dart';
import 'package:farm_guide/constants/colors.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class WrapperPage extends StatelessWidget {
  const WrapperPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Check if the user is already signed in
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            body: Center(
              child: CircularProgressIndicator(
                color: AppColors.green1,
              ),
            ),
          );
        } else if (snapshot.hasData) {
          return const MainPage();
        } else {
          return const SigninPage();
        }
      },
    );
  }
}
