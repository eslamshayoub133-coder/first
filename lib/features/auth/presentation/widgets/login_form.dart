import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:weather_stage_2_test/app/router.dart';
import 'package:weather_stage_2_test/features/auth/presentation/widgets/email_field.dart';
import 'package:weather_stage_2_test/features/auth/presentation/widgets/login_button.dart';
import 'package:weather_stage_2_test/features/auth/presentation/widgets/password_field.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _login() {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    context.read<AuthCubit>().login(email, password);
  }

  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        final isLoading = state == const AuthState.loading();

        return Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Welcome',
                style: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 24.h),
              EmailField(controller: emailController),
              SizedBox(height: 16.h),
              PasswordField(controller: passwordController),
              SizedBox(height: 24.h),
              LoginButton(
                isLoading: isLoading,
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _login();
                  }
                },
              ),
              SizedBox(height: 24.h),

              TextButton(
                onPressed: () {
                  context.go(AppRouter.register);
                },
                child: const Text("Don't have an account? Register"),
              ),
            ],
          ),
        );
      },
    );
  }
}
