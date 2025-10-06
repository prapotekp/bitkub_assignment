part of 'home_cubit.dart';

enum HomeStateStatus {
  init,
  logout,
}

class HomeState extends Equatable {
  const HomeState({
    this.status = HomeStateStatus.init,
    this.phone = '',
    this.firstName = '',
    this.lastName = '',
  });

  final HomeStateStatus status;
  final String phone;
  final String firstName;
  final String lastName;

  HomeState copyWith({
    HomeStateStatus? status,
    String? phone,
    String? firstName,
    String? lastName,
  }) {
    return HomeState(
      status: status ?? this.status,
      phone: phone ?? this.phone,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
    );
  }

  @override
  List<Object> get props => [status, phone, firstName, lastName];
}
