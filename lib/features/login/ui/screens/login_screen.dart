import 'package:banking_app/core/shared_widgets/app_text_button.dart';
import 'package:banking_app/features/login/ui/widgets/login_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/login_cubit.dart';
import '../../logic/login_state.dart';
import '../../../../core/routing/routes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    final cubit = context.read<LoginCubit>();
    cubit.userNumberController.addListener(_validateInputs);
    cubit.passwordController.addListener(_validateInputs);
  }

  void _validateInputs() {
    final cubit = context.read<LoginCubit>();
    final isValid =
        cubit.userNumberController.text.trim().isNotEmpty &&
        cubit.passwordController.text.isNotEmpty;

    if (isValid != isButtonEnabled) {
      setState(() {
        isButtonEnabled = isValid;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 50),
                Text(
                  'Welcome Back',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Login now to continue',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(color: Colors.grey),
                ),
                const SizedBox(height: 36),

                const LoginForm(),

                const SizedBox(height: 40),

                _buildLoginBlocListener(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoginBlocListener() {
    return BlocConsumer<LoginCubit, LoginState>(
      listenWhen: (previous, current) =>
          current is Loading || current is Success || current is Error,
      listener: (context, state) {
        state.whenOrNull(
          loading: () {},
          success: (loginResponse) {
            FocusScope.of(context).unfocus();

            if (loginResponse.role == 1) {
              Navigator.of(
                context,
              ).pushNamedAndRemoveUntil(Routes.homeScreen, (route) => false);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Access denied. You are not authorized."),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          error: (errorModel) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  errorModel.message ?? "Something went wrong",
                  style: const TextStyle(fontFamily: 'Cairo'),
                  textAlign: TextAlign.right,
                ),
                backgroundColor: Colors.red,
              ),
            );
          },
        );
      },
      builder: (context, state) {
        return state.maybeWhen(
          loading: () => const Center(child: CircularProgressIndicator()),
          orElse: () => AppTextButton(
            buttonText: "Log In",
            textStyle: const TextStyle(
              fontSize: 16,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
            onPressed: isButtonEnabled
                ? () {
                    FocusScope.of(context).unfocus();

                    context.read<LoginCubit>().emitLoginStates();
                  }
                : null,
          ),
        );
      },
    );
  }
}
