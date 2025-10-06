part of 'sign_up_cubit.dart';

enum SignUpStateStatus {
  phone,
  otp,
  password,
  success,
}

class SignUpState extends Equatable {
  const SignUpState({
    this.status = SignUpStateStatus.phone,
    this.stepIndex = 0,
    this.otp = '',
    this.phone = '',
    this.password = '',
  });

  final SignUpStateStatus status;
  final int stepIndex;
  final String otp;
  final String phone;
  final String password;

  SignUpState copyWith({
    SignUpStateStatus? status,
    int? stepIndex,
    String? otp,
    String? generatedOtp,
    String? phone,
    String? password,
  }) {
    return SignUpState(
      status: status ?? this.status,
      stepIndex: stepIndex ?? this.stepIndex,
      password: password ?? this.password,
      phone: phone ?? this.phone,
      otp: otp ?? this.otp,
    );
  }

  @override
  List<Object> get props => [
        status,
        stepIndex,
        otp,
        phone,
        password,
      ];
}
