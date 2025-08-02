import 'package:boarding/core/theme/app_palette.dart';
import 'package:boarding/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:boarding/features/auth/presentation/widgets/auth_button.dart';
import 'package:boarding/features/auth/presentation/widgets/auth_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';

class ResetPasswordPage extends StatefulWidget {
  final String email;

  const ResetPasswordPage({super.key, required this.email});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final otpController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    otpController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(backgroundColor: colorScheme.surface),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: BlocConsumer<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthFailure) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              } else if (state is AuthPasswordResetSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Password reset successfully!')),
                );
                context.go('/signin');
              }
            },
            builder: (context, state) {
              return Form(
                key: formKey,
                child: Column(
                  children: [
                    SizedBox(height: 40),
                    Icon(
                      Icons.lock_reset,
                      size: 80,
                      color: colorScheme.primary,
                    ),
                    SizedBox(height: 32),
                    Text(
                      "Reset Password",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        "Enter the 6-digit code sent to ${widget.email} and your new password",
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: colorScheme.onSurface.withValues(alpha: 0.7),
                          height: 1.5,
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Pinput(
                        length: 6,
                        controller: otpController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter the verification code';
                          }
                          if (value.length != 6) {
                            return 'Code must be 6 digits';
                          }
                          return null;
                        },
                        defaultPinTheme: PinTheme(
                          width: 56,
                          height: 56,
                          textStyle: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppPalette.greyColor),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    AuthField(
                      labelText: 'New Password',
                      hintText: 'Enter your new password',
                      controller: passwordController,
                      isObscureText: true,
                    ),
                    const SizedBox(height: 16),
                    SizedBox(height: 16),
                    AuthButton(
                      buttonText: "Reset Password",
                      onPressed: () {
                        if (formKey.currentState?.validate() ?? false) {
                          context.read<AuthBloc>().add(
                            AuthResetPassword(
                              email: widget.email.trim(),
                              token: otpController.text.trim(),
                              newPassword: passwordController.text.trim(),
                            ),
                          );
                        }
                      },
                      isLoading: state is AuthLoading,
                    ),
                    SizedBox(height: 16),
                    TextButton(
                      onPressed: () {
                        context.read<AuthBloc>().add(
                          AuthForgotPassword(email: widget.email),
                        );
                      },
                      child: Text(
                        "Didn't receive the code? Resend",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppPalette.blueColor,
                          fontWeight: FontWeight.w600,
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
