import 'package:farm_guide/constants/textStyle.dart';
import 'package:farm_guide/services/auth_service.dart';
import 'package:farm_guide/widgets/custom_text_form_feild.dart';
import 'package:farm_guide/widgets/large_button.dart';
import 'package:flutter/material.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    /// Loading state
    bool _isLoading = false;

    /// Form key
    final _formKey = GlobalKey<FormState>();

    /// Text editing controllers
    final TextEditingController _recoveryEmailController =
        TextEditingController();

    /// Recover Button
    Future<void> _recoverPassword() async {
      if (!_formKey.currentState!.validate()) return;

      try {
        await AuthService().forgotPassword(
          email: _recoveryEmailController.text.trim(),
        );

        // Show success dialog
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text('Password Reset Email Sent'),
            content: Text(
              'A password reset link has been sent to your email address. '
              'Please check your inbox and follow the instructions to reset your password.',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close the dialog
                  Navigator.of(context).pop(); // Go back to previous screen
                },
                child: Text('OK'),
              ),
            ],
          ),
        );
      } catch (e) {
        // Show error dialog
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text('Error'),
            content: Text(e.toString()),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text('OK'),
              ),
            ],
          ),
        );
      }
    }

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 20, horizontal: 40),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Text(
                    "Forgot Your Password?",
                    style: AppTextstyle.title1.copyWith(
                      fontSize: 42,
                    ),
                  ),
                  SizedBox(height: 40),
                  CustomTextFormField(
                    hintText: "Email",
                    controller: _recoveryEmailController,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  SizedBox(height: 40),
                  LargeButton(
                    text: "Recover",
                    onPressed: _recoverPassword,
                    isLoading: _isLoading,
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
