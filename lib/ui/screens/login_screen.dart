import 'package:assignment_taskmanager_module_20/data/controllers/login_controller.dart';
import 'package:assignment_taskmanager_module_20/data/controllers/task_manager_inheritedwidget.dart';
import 'package:assignment_taskmanager_module_20/ui/screens/forget_password_otp_veirfy.dart';
import 'package:assignment_taskmanager_module_20/ui/screens/main_nav_bar.dart';
import 'package:assignment_taskmanager_module_20/ui/screens/signup_screen.dart';
import 'package:assignment_taskmanager_module_20/ui/widgets/screen_background.dart';
import 'package:assignment_taskmanager_module_20/ui/widgets/snack_bar_message.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  static const String name = '/login';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // late final LoginController loginController;

  @override
  Widget build(BuildContext context) {
    // final loginController = TaskManagerInheritedwidget.of(
    //   context,
    // )!.loginController;

    return Scaffold(
      body: ScreenBackground(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 150),
                  Text(
                    'Get Started With',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _emailTEController,
                    decoration: InputDecoration(hintText: 'Email'),
                    validator: (String? value) {
                      String inputText = value ?? '';
                      if (EmailValidator.validate(inputText) == false) {
                        return 'Enter a valid email';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _passwordTEController,
                    obscureText: true,
                    decoration: InputDecoration(hintText: 'Password'),
                    validator: (String? value) {
                      if ((value?.length ?? 0) <= 6) {
                        return 'Password should more than 6 letters';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  Consumer<LoginController>(
                    builder: (context, loginController, child) {
                      return Visibility(
                        visible: loginController.logInProgress == false,
                        replacement: Center(child: CircularProgressIndicator()),
                        child: FilledButton(
                          onPressed: _onTapLoginButton,
                          child: Text("Login", style: TextStyle(fontSize: 18)),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 25),
                  Center(
                    child: Column(
                      children: [
                        TextButton(
                          onPressed: _onTapForgotPasswordButton,
                          child: Text(
                            'Forgot Password?',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                        RichText(
                          text: TextSpan(
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                            ),
                            text: "Don't have an account? ",
                            children: [
                              TextSpan(
                                text: 'Sign up',
                                style: TextStyle(color: Colors.blue),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = _onTapSignUpButton,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onTapSignUpButton() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SignupScreen()),
    );
  }

  void _onTapForgotPasswordButton() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ForgetPasswordOTPVerifyScreen()),
    );
  }

  void _onTapLoginButton() {
    if (_formKey.currentState!.validate()) {
      _login();
    }
  }

  Future<void> _login() async {
    // final loginController = TaskManagerInheritedwidget.of(
    //   context,
    // )!.loginController;

    // final bool isSuccess = await loginController.login(
    //   _emailTEController.text.trim(),
    //   _passwordTEController.text,
    // );
    final bool isSuccess = await context.read<LoginController>().login(
      _emailTEController.text.trim(),
      _passwordTEController.text,
    );

    if (isSuccess) {
      await Navigator.pushNamedAndRemoveUntil(
        context,
        MainNavBar.name,
        (predicate) => false,
      );
    } else {
      showSnackBarMessage(
        context,
        context.read<LoginController>().errorMessage!,
      );
    }
  }

  @override
  void dispose() {
    _emailTEController.dispose();
    _passwordTEController.dispose();
    super.dispose();
  }
}
