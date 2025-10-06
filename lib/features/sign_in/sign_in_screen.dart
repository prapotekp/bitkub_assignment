import 'package:bitkub_assignment/core/services/auth_service.dart';
import 'package:bitkub_assignment/core/services/session_manager.dart';
import 'package:bitkub_assignment/features/home/home_screen.dart';
import 'package:bitkub_assignment/features/sign_in/cubit/sign_in_cubit.dart';
import 'package:bitkub_assignment/features/sign_up/sign_up_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SignInCubit(AuthService(), SessionManager()),
      child: const SignInView(),
    );
  }
}

class SignInView extends StatefulWidget {
  const SignInView({super.key});

  @override
  State<SignInView> createState() => _SignInViewState();
}

class _SignInViewState extends State<SignInView> {
  late final SignInCubit signInCubit;

  final phoneNoController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void initState() {
    signInCubit = context.read<SignInCubit>();

    phoneNoController.addListener(() {
      signInCubit.onPhoneChangeEvent(phoneNoController.text);
    });
    passwordController.addListener(() {
      signInCubit.onPasswordChangeEvent(passwordController.text);
    });
    super.initState();
  }

  @override
  void dispose() {
    phoneNoController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sign In")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocConsumer<SignInCubit, SignInState>(
            listenWhen: (previous, current) =>
                previous.status != current.status,
            listener: (context, state) {
              if (state.status == SignInStateStatus.success) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HomeScreen(),
                  ),
                );
              }
              if (state.status == SignInStateStatus.failed) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                        'Login failed. Please check your phone number and password.'),
                  ),
                );
              }
            },
            builder: (context, state) {
              return Column(
                children: [
                  TextField(
                    controller: phoneNoController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: "Phone",
                    ),
                  ),
                  TextField(
                      controller: passwordController,
                      obscureText: true,
                      decoration: const InputDecoration(labelText: "Password")),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => signInCubit.onSignInEvent(),
                    child: const Text("Sign In"),
                  ),
                  TextButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SignUpScreen(),
                      ),
                    ),
                    child: const Text("Sign Up"),
                  )
                ],
              );
            }),
      ),
    );
  }
}
