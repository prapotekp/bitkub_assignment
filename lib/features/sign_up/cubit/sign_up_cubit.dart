import 'package:bitkub_assignment/core/services/auth_service.dart';
import 'package:bitkub_assignment/core/services/session_manager.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  final AuthService authService;
  final SessionManager sessionManager;

  SignUpCubit(this.authService, this.sessionManager)
      : super(const SignUpState());

  void onPhoneChangeEvent(String phone) {
    emit(state.copyWith(phone: phone));
  }

  void onOtpChangeEvent(String otp) {
    emit(state.copyWith(otp: otp));
  }

  void onPasswordChangeEvent(String password) {
    emit(state.copyWith(password: password));
  }

  void onStepContinueEvent() {
    switch (state.status) {
      case SignUpStateStatus.phone:
        emit(state.copyWith(
          status: SignUpStateStatus.otp,
          stepIndex: state.stepIndex + 1,
        ));
        break;
      case SignUpStateStatus.otp:
        final verifyOtp = authService.verifyOtp(otp: state.otp);
        if (verifyOtp) {
          emit(state.copyWith(
            status: SignUpStateStatus.password,
            stepIndex: state.stepIndex + 1,
          ));
        }
        break;
      case SignUpStateStatus.password:
        emit(state.copyWith(
          status: SignUpStateStatus.success,
          stepIndex: state.stepIndex + 1,
        ));
        break;
      default:
        break;
    }
  }

  void onStepCancelEvent() {
    final stepIndex = state.stepIndex;

    final statusSequence = [
      SignUpStateStatus.phone,
      SignUpStateStatus.otp,
      SignUpStateStatus.password,
    ];

    if (stepIndex > 0 && stepIndex < statusSequence.length) {
      emit(state.copyWith(
        status: statusSequence[stepIndex - 1],
        stepIndex: stepIndex - 1,
      ));
    }
  }

  Future<void> onLoginEvent() async {
    await sessionManager.loginSession();
  }
}
