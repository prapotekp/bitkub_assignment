import 'package:bitkub_assignment/core/services/auth_service.dart';
import 'package:bitkub_assignment/core/services/session_manager.dart';
import 'package:bitkub_assignment/features/home/home_screen.dart';
import 'package:bitkub_assignment/features/sign_up/cubit/sign_up_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SignUpCubit(AuthService(), SessionManager()),
      child: const SignUpView(),
    );
  }
}

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  late final SignUpCubit signUpCubit;

  final formKeyOtp = GlobalKey<FormState>();

  final phoneNoController = TextEditingController();
  final otpController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void initState() {
    signUpCubit = context.read<SignUpCubit>();

    phoneNoController.addListener(() {
      signUpCubit.onPhoneChangeEvent(phoneNoController.text);
    });
    otpController.addListener(() {
      signUpCubit.onOtpChangeEvent(otpController.text);
    });
    passwordController.addListener(() {
      signUpCubit.onPasswordChangeEvent(passwordController.text);
    });
    super.initState();
  }

  @override
  void dispose() {
    phoneNoController.dispose();
    otpController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void listener(context, state) {
    switch (state.status) {
      case SignUpStateStatus.success:
        signUpCubit.onLoginEvent();
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => const HomeScreen()),
          (_) => false,
        );
      case SignUpStateStatus.otp:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Your OTP for Sign up is 1234'),
          ),
        );
      case SignUpStateStatus.password:
      case SignUpStateStatus.phone:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sign Up")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocConsumer<SignUpCubit, SignUpState>(
            listenWhen: (previous, current) =>
                previous.status != current.status,
            listener: listener,
            builder: (context, state) {
              return Stepper(
                currentStep: state.stepIndex,
                onStepCancel: () {
                  signUpCubit.onStepCancelEvent();
                },
                onStepContinue: () {
                  signUpCubit.onStepContinueEvent();
                },
                steps: <Step>[
                  Step(
                    state: state.status != SignUpStateStatus.phone
                        ? StepState.complete
                        : StepState.indexed,
                    isActive: true,
                    title: const Text('Fill your phone number'),
                    content: Container(
                      alignment: Alignment.centerLeft,
                      child: TextField(
                        controller: phoneNoController,
                        decoration: const InputDecoration(labelText: "Phone"),
                        keyboardType: TextInputType.phone,
                        maxLength: 10,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                      ),
                    ),
                  ),
                  Step(
                    state: [SignUpStateStatus.phone, SignUpStateStatus.otp]
                            .contains(state.status)
                        ? StepState.complete
                        : StepState.indexed,
                    isActive: state.stepIndex > 0,
                    title: const Text('Enter OTP'),
                    content: Container(
                      alignment: Alignment.centerLeft,
                      child: TextField(
                        controller: otpController,
                        decoration: const InputDecoration(labelText: "OTP"),
                        keyboardType: TextInputType.number,
                        maxLength: 4,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                      ),
                    ),
                  ),
                  Step(
                    isActive: state.status == SignUpStateStatus.password,
                    title: const Text('Setup your password'),
                    content: Container(
                      alignment: Alignment.centerLeft,
                      child: TextField(
                        controller: passwordController,
                        decoration:
                            const InputDecoration(labelText: "Password"),
                      ),
                    ),
                  ),
                  Step(
                    isActive: state.status == SignUpStateStatus.success,
                    title: const Text('Success'),
                    content: Container(),
                  ),
                ],
              );
            }),
      ),
    );
  }
}
