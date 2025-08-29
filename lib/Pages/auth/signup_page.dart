import 'package:farm_guide/constants/colors.dart';
import 'package:farm_guide/constants/textStyle.dart';
import 'package:farm_guide/services/auth_service.dart';
import 'package:farm_guide/widgets/custom_text_form_feild.dart';
import 'package:farm_guide/widgets/large_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  /// Loading state
  bool _isLoading = false;

  /// Form key
  final _formKey = GlobalKey<FormState>();

  /// Text Editing Controllers
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // Sign up button Function
  Future<void> signUp() async {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() {
        _isLoading = true;
      });

      try {
        await AuthService().signupNewUser(
          name: _fullNameController.text.trim(),
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        );

        GoRouter.of(context).go("/mainPage");
      } catch (error) {
        print("Create user error: $error");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              "Error creating user: $error",
            ),
          ),
        );
      } finally {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Sign Up",
                    style: AppTextstyle.title1.copyWith(
                      fontSize: 52,
                    ),
                  ),
                  SizedBox(height: 20),
                  CustomTextFormField(
                    hintText: "Name",
                    controller: _fullNameController,
                    keyboardType: TextInputType.text,
                    obscureText: false,
                    validator: (p0) {
                      if (p0 == null || p0.isEmpty) {
                        return "Please enter your name";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20),
                  CustomTextFormField(
                    hintText: "Email",
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    obscureText: false,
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
                  SizedBox(height: 20),
                  CustomTextFormField(
                    hintText: "Confirm Password",
                    controller: _confirmPasswordController,
                    keyboardType: TextInputType.text,
                    obscureText: true,
                    validator: (p0) {
                      if (p0 == null || p0.isEmpty) {
                        return "Please enter confirm password";
                      } else if (p0.length < 6) {
                        return "Password must be at least 6 characters long";
                      } else if (p0 != _passwordController.text) {
                        return "Password do not match";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 40),
                  LargeButton(
                    text: "Sign Up",
                    onPressed: signUp,
                    isLoading: _isLoading,
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already have an account?",
                      ),
                      TextButton(
                        onPressed: () {
                          GoRouter.of(context).go("/signin");
                        },
                        child: Text(
                          "Sign In",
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
