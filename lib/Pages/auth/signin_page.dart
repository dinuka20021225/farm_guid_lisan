import 'package:farm_guide/Pages/auth/forgot_password_page.dart';
import 'package:farm_guide/constants/colors.dart';
import 'package:farm_guide/constants/textStyle.dart';
import 'package:farm_guide/services/auth_service.dart';
import 'package:farm_guide/widgets/custom_text_form_feild.dart';
import 'package:farm_guide/widgets/google_button.dart';
import 'package:farm_guide/widgets/large_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SigninPage extends StatefulWidget {
  const SigninPage({super.key});

  @override
  State<SigninPage> createState() => _SigninPageState();
}

class _SigninPageState extends State<SigninPage> {
  /// Loading state
  bool _isLoading = false;

  // Form Key
  final _formKey = GlobalKey<FormState>();

  /// Text editing controllers
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  /// Sign in User button Function
  Future<void> _signInUser() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isLoading = true);
    try {
      await AuthService().signIn(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      // Navigate using GoRouter and replace current page
      GoRouter.of(context).go("/mainPage");
    } catch (error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Sign In Failed: $error")),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  /// Google button Function
  Future<void> _signInWithGoogle() async {
    setState(() => _isLoading = true);
    try {
      await AuthService().signInWithGoogle();
      // Navigate using GoRouter after successful Google sign-in
      GoRouter.of(context).go("/mainPage");
    } catch (error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Google Sign In Failed: $error")),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    "lib/assets/logo.png",
                    width: 200,
                  ),
                  SizedBox(height: 30),
                  Text(
                    "Sign In Your Account",
                    style: AppTextstyle.title1.copyWith(
                      fontSize: 42,
                    ),
                  ),
                  SizedBox(height: 30),
                  CustomTextFormField(
                    hintText: "Email",
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    validator: (p0) {
                      if (p0 == null || p0.isEmpty) {
                        return "Please enter your email";
                      } else if ((!RegExp(r'^[^@]+@[^@]+\.[^@]+')
                          .hasMatch(p0))) {
                        return "Please enter a valid email address";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20),
                  CustomTextFormField(
                    hintText: "Password",
                    controller: _passwordController,
                    keyboardType: TextInputType.text,
                    obscureText: true,
                    validator: (p0) {
                      if (p0 == null || p0.isEmpty) {
                        return "Please enter your password";
                      } else if (p0.length < 6) {
                        return "Password must be at least 6 characters long";
                      }
                      return null;
                    },
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        style: ButtonStyle(
                            overlayColor:
                                MaterialStateProperty.all(Colors.transparent)),
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => ForgotPasswordPage(),
                            ),
                          );
                        },
                        child: Text(
                          "Forgot Password?",
                          style: TextStyle(
                            color: AppColors.green1,
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.green1,
                          ),
                        ),
                      ),
                    ],
                  ),
                  LargeButton(
                    text: "Sign In",
                    onPressed: _signInUser,
                    isLoading: _isLoading,
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          thickness: 1,
                          color: AppColors.black.withOpacity(0.5),
                        ),
                      ),
                      SizedBox(width: 5),
                      Text("OR Sign In With"),
                      SizedBox(width: 5),
                      Expanded(
                        child: Divider(
                          thickness: 1,
                          color: AppColors.black.withOpacity(0.5),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  GoogleButton(
                    onPressed: _signInWithGoogle,
                    isLoading: _isLoading,
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account?",
                      ),
                      TextButton(
                        onPressed: () {
                          GoRouter.of(context).go("/signup");
                        },
                        child: Text(
                          "Sign Up",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.green1,
                            color: AppColors.green1,
                          ),
                        ),
                      ),
                    ],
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
