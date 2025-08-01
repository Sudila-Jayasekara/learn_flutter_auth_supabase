import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:learn_flutter_auth_with_bloc/core/theme/app_palette.dart';
import 'package:learn_flutter_auth_with_bloc/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:learn_flutter_auth_with_bloc/features/auth/presentation/widgets/auth_field.dart';
import 'package:learn_flutter_auth_with_bloc/features/auth/presentation/widgets/auth_button.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(15.0),
          child: BlocConsumer<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthFailure) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              } else if (state is AuthOTPSent) {
                context.push('/verify-otp', extra: state.email);
              }
            },
            builder: (context, state) {
              return Form(
                key: formKey,
                child: Column(
                  children: [
                    SizedBox(height: screenHeight * 0.05),
                    const Text(
                      "Sign Up",
                      style: TextStyle(
                        fontSize: 50,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.035),
                    AuthField(
                      labelText: 'First Name',
                      hintText: 'Enter your first name',
                      controller: firstNameController,
                    ),
                    SizedBox(height: screenHeight * 0.015),
                    AuthField(
                      labelText: 'Last Name',
                      hintText: 'Enter your last name',
                      controller: lastNameController,
                    ),
                    SizedBox(height: screenHeight * 0.015),
                    AuthField(
                      labelText: 'Email',
                      hintText: 'Enter your email',
                      controller: emailController,
                    ),
                    SizedBox(height: screenHeight * 0.015),
                    AuthField(
                      labelText: 'Password',
                      hintText: 'Enter your password',
                      controller: passwordController,
                      isObscureText: true,
                    ),
                    SizedBox(height: screenHeight * 0.025),
                    AuthButton(
                      buttonText: "Sign Up",
                      onPressed: () {
                        if (formKey.currentState?.validate() ?? false) {
                          context.read<AuthBloc>().add(
                            AuthSignUp(
                              firstName:
                                  firstNameController.text.trim().toLowerCase(),
                              lastName:
                                  lastNameController.text.trim().toLowerCase(),
                              email: emailController.text.trim().toLowerCase(),
                              password: passwordController.text.trim(),
                            ),
                          );
                        }
                      },
                      isLoading: state is AuthLoading,
                    ),
                    SizedBox(height: screenHeight * 0.025),
                    GestureDetector(
                      onTap: () {
                        context.go('/signin');
                      },
                      child: RichText(
                        text: TextSpan(
                          text: 'Already have an account?',
                          style: Theme.of(context).textTheme.titleMedium,
                          children: [
                            TextSpan(
                              text: ' Sign In',
                              style: Theme.of(
                                context,
                              ).textTheme.titleMedium?.copyWith(
                                color: AppPalette.blueColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
