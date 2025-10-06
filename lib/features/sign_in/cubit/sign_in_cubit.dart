import 'package:bitkub_assignment/core/services/auth_service.dart';
import 'package:bitkub_assignment/core/services/session_manager.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'sign_in_state.dart';

class SignInCubit extends Cubit<SignInState> {
  final AuthService authService;
  final SessionManager sessionManager;

  SignInCubit(this.authService, this.sessionManager)
      : super(const SignInState());

  void onPhoneChangeEvent(String phone) {
    emit(state.copyWith(phone: phone));
  }

  void onPasswordChangeEvent(String password) {
    emit(state.copyWith(password: password));
  }

  void onSignInEvent() {
    final isValid = authService.login(state.phone, state.password);

    if (isValid) {
      sessionManager.loginSession();
      emit(state.copyWith(status: SignInStateStatus.success));
    } else {
      emit(state.copyWith(status: SignInStateStatus.failed));
    }
  }
}
