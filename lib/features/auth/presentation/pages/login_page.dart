import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:weather_stage_2_test/features/theme/presentation/widgets/theme_picker_sheet.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';
import '../widgets/login_form.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => showThemePickerSheet(context),
            icon: const Icon(Icons.palette_outlined),
          ),
        ],
      ),

      body: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          state.whenOrNull(
            authenticated: (email) {
              context.go('/home');
            },
            emailNotVerified: () {
              context.go('/verify-email');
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
          child: Center(child: SingleChildScrollView(child: LoginForm())),
        ),
      ),
    );
  }
}
