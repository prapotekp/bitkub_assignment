import 'package:bitkub_assignment/core/services/session_manager.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final SessionManager sessionManager;

  HomeCubit(this.sessionManager) : super(const HomeState());

  void initialEvent() async {
    const phone = "123456789";
    const firstName = "Bitkub";
    const lastName = "Assignment";

    emit(state.copyWith(
      phone: phone,
      firstName: firstName,
      lastName: lastName,
    ));
  }

  void onLogoutEvent() async {
    await sessionManager.clearSession();
    emit(state.copyWith(status: HomeStateStatus.logout));
  }
}
