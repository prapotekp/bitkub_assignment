import 'package:bitkub_assignment/core/services/session_manager.dart';
import 'package:bitkub_assignment/features/home/cubit/home_cubit.dart';
import 'package:bitkub_assignment/features/sign_in/sign_in_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(SessionManager()),
      child: const HomeView(),
    );
  }
}

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late final HomeCubit homeCubit;

  @override
  void initState() {
    homeCubit = context.read<HomeCubit>();
    homeCubit.initialEvent();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
      ),
      body: BlocConsumer<HomeCubit, HomeState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: (context, state) {
          if (state.status == HomeStateStatus.logout) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const SignInScreen(),
              ),
            );
          }
        },
        builder: (context, state) {
          return Center(
            child:
                Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text("Phone:${state.phone}"),
              Text("First Name: ${state.firstName}"),
              Text("Last Name: ${state.lastName}"),
              const SizedBox(height: 20),
              ElevatedButton(
                  onPressed: () => homeCubit.onLogoutEvent(),
                  child: const Text("Logout")),
            ]),
          );
        },
      ),
    );
  }
}
