import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:weather_stage_2_test/app/router.dart';

import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';

class VerifyEmailPage extends StatelessWidget {
  const VerifyEmailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Verify Email')),
      body: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          state.whenOrNull(
            authenticated: (_) {
              context.go(AppRouter.home);
            },
            verificationEmailSent: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Verification email sent')),
              );
            },
            emailNotVerified: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Email is not verified yet')),
              );
            },
            error: (message) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(message)));
            },
          );
        },
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Center(
            child: BlocBuilder<AuthCubit, AuthState>(
              builder: (context, state) {
                final isLoading = state.maybeWhen(
                  loading: () => true,
                  orElse: () => false,
                );

                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'We sent a verification email to your inbox.',
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 12.h),
                    const Text(
                      'Please verify your email, then press the button below.',
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 24.h),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: isLoading
                            ? null
                            : () {
                                context.read<AuthCubit>().checkEmailVerified();
                              },
                        child: isLoading
                            ? SizedBox(
                                width: 20.w,
                                height: 20.w,
                                child: const CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text('I Verified My Email'),
                      ),
                    ),
                    SizedBox(height: 12.h),
                    TextButton(
                      onPressed: () {
                        context.read<AuthCubit>().resendVerificationEmail();
                      },
                      child: const Text('Resend Email'),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
