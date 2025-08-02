import 'package:boarding/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:boarding/features/auth/presentation/widgets/auth_button.dart';
import 'package:boarding/features/auth/presentation/widgets/auth_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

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
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(backgroundColor: colorScheme.surface),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: BlocConsumer<AuthBloc, AuthState>(
            listener: (context, state) {
              if (!mounted || !(ModalRoute.of(context)?.isCurrent ?? true)) {
                return;
              }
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
                    SizedBox(height: 60),
                    const Text(
                      "Sign Up",
                      style: TextStyle(
                        fontSize: 50,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 32),
                    AuthField(
                      labelText: 'First Name',
                      hintText: 'Enter your first name',
                      controller: firstNameController,
                    ),
                    SizedBox(height: 16),
                    AuthField(
                      labelText: 'Last Name',
                      hintText: 'Enter your last name',
                      controller: lastNameController,
                    ),
                    SizedBox(height: 16),
                    AuthField(
                      labelText: 'Email',
                      hintText: 'Enter your email',
                      controller: emailController,
                    ),
                    SizedBox(height: 16),
                    AuthField(
                      labelText: 'Password',
                      hintText: 'Enter your password',
                      controller: passwordController,
                      isObscureText: true,
                    ),
                    SizedBox(height: 16),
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
                    SizedBox(height: 16),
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
                                color: colorScheme.primary,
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
