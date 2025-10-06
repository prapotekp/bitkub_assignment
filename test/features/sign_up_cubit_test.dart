import 'package:bitkub_assignment/features/sign_up/cubit/sign_up_cubit.dart';
import 'package:bitkub_assignment/core/services/auth_service.dart';
import 'package:bitkub_assignment/core/services/session_manager.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

class MockAuthService extends Mock implements AuthService {}

class MockSessionManager extends Mock implements SessionManager {}

void main() {
  late SignUpCubit signUpCubit;
  late MockAuthService authService;
  late MockSessionManager sessionManager;

  setUp(() {
    authService = MockAuthService();
    sessionManager = MockSessionManager();
    signUpCubit = SignUpCubit(authService, sessionManager);
  });

  tearDown(() {
    signUpCubit.close();
  });

  blocTest<SignUpCubit, SignUpState>(
    'emits state with updated phone when onPhoneChangeEvent is called',
    build: () => signUpCubit,
    act: (cubit) => cubit.onPhoneChangeEvent('0812345678'),
    expect: () => [
      signUpCubit.state.copyWith(phone: '0812345678'),
    ],
  );

  blocTest<SignUpCubit, SignUpState>(
    'emits state with updated otp when onOtpChangeEvent is called',
    build: () => signUpCubit,
    act: (cubit) => cubit.onOtpChangeEvent('123456'),
    expect: () => [
      signUpCubit.state.copyWith(otp: '123456'),
    ],
  );

  blocTest<SignUpCubit, SignUpState>(
    'emits state with updated password when onPasswordChangeEvent is called',
    build: () => signUpCubit,
    act: (cubit) => cubit.onPasswordChangeEvent('password123'),
    expect: () => [
      signUpCubit.state.copyWith(password: 'password123'),
    ],
  );

  blocTest<SignUpCubit, SignUpState>(
    'emits state with status otp and stepIndex incremented when onStepContinueEvent is called from phone step',
    build: () => signUpCubit,
    seed: () =>
        const SignUpState(status: SignUpStateStatus.phone, stepIndex: 0),
    act: (cubit) => cubit.onStepContinueEvent(),
    expect: () => [
      const SignUpState(status: SignUpStateStatus.otp, stepIndex: 1),
    ],
  );

  blocTest<SignUpCubit, SignUpState>(
    'emits state with status success and stepIndex incremented when onStepContinueEvent is called from password step',
    build: () => signUpCubit,
    seed: () =>
        const SignUpState(status: SignUpStateStatus.password, stepIndex: 2),
    act: (cubit) => cubit.onStepContinueEvent(),
    expect: () => [
      const SignUpState(status: SignUpStateStatus.success, stepIndex: 3),
    ],
  );

  blocTest<SignUpCubit, SignUpState>(
    'emits previous step and status when onStepCancelEvent is called',
    build: () => signUpCubit,
    seed: () => const SignUpState(status: SignUpStateStatus.otp, stepIndex: 1),
    act: (cubit) => cubit.onStepCancelEvent(),
    expect: () => [
      const SignUpState(status: SignUpStateStatus.phone, stepIndex: 0),
    ],
  );
}
