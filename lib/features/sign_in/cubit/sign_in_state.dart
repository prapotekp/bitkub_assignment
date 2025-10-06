part of 'sign_in_cubit.dart';

enum SignInStateStatus {
  init,
  success,
  failed,
}

class SignInState extends Equatable {
  const SignInState({
    this.status = SignInStateStatus.init,
    this.phone = '',
    this.password = '',
  });

  final SignInStateStatus status;
  final String phone;
  final String password;

  SignInState copyWith({
    SignInStateStatus? status,
    String? phone,
    String? password,
  }) {
    return SignInState(
      status: status ?? this.status,
      phone: phone ?? this.phone,
      password: password ?? this.password,
    );
  }

  @override
  List<Object> get props => [status, phone, password];
}
