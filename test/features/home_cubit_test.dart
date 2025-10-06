import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bitkub_assignment/features/home/cubit/home_cubit.dart';
import 'package:bitkub_assignment/core/services/session_manager.dart';
import 'package:mockito/mockito.dart';

class MockSessionManager extends Mock implements SessionManager {}

void main() {
  late MockSessionManager mockSessionManager;
  late HomeCubit homeCubit;

  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    mockSessionManager = MockSessionManager();
    homeCubit = HomeCubit(mockSessionManager);
  });

  tearDown(() {
    homeCubit.close();
  });

  blocTest<HomeCubit, HomeState>(
    'emits state with default user data when initialEvent is called',
    build: () => homeCubit,
    act: (cubit) => cubit.initialEvent(),
    expect: () => [
      const HomeState(
        phone: "123456789",
        firstName: "Bitkub",
        lastName: "Assignment",
        status: HomeStateStatus.init,
      ),
    ],
  );
}
