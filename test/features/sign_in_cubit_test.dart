import 'package:bitkub_assignment/core/services/auth_service.dart';
import 'package:bitkub_assignment/core/services/session_manager.dart';
import 'package:bitkub_assignment/features/sign_in/cubit/sign_in_cubit.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

class MockAuthService extends Mock implements AuthService {}

class MockSessionManager extends Mock implements SessionManager {}

void main() {
  late SignInCubit signInCubit;
  late AuthService authService;
  late MockSessionManager sessionManager;

  setUp(() {
    authService = MockAuthService();
    sessionManager = MockSessionManager();
    signInCubit = SignInCubit(authService, sessionManager);
  });

  tearDown(() {
    signInCubit.close();
  });

  blocTest<SignInCubit, SignInState>(
    'emits state with updated phone when onPhoneChangeEvent is called',
    build: () => signInCubit,
    act: (cubit) => cubit.onPhoneChangeEvent('0812345678'),
    expect: () => [
      signInCubit.state.copyWith(phone: '0812345678'),
    ],
  );

  blocTest<SignInCubit, SignInState>(
    'emits state with updated password when onPasswordChangeEvent is called',
    build: () => signInCubit,
    act: (cubit) => cubit.onPasswordChangeEvent('password123'),
    expect: () => [
      signInCubit.state.copyWith(password: 'password123'),
    ],
  );
}
