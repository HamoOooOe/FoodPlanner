import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foodplanner/core/network/failures.dart';
import 'package:foodplanner/core/state/view_state.dart';
import 'package:foodplanner/data/fakes/fakes.dart';
import 'package:foodplanner/domain/models/models.dart';
import 'package:foodplanner/domain/repositories/repositories.dart';
import 'package:foodplanner/features/profile/cubit/profile_cubit.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late FakeAuthRepository fakeAuth;
  late _MockAuthRepository mockAuth;

  setUp(() {
    fakeAuth = FakeAuthRepository(initialUser: FakeData.mockUser);
    mockAuth = _MockAuthRepository();
  });

  tearDown(() => fakeAuth.dispose());

  blocTest<ProfileCubit, ViewState<UserEntity>>(
    'emits Loading then Data for a signed-in user',
    build: () => ProfileCubit(fakeAuth),
    act: (ProfileCubit cubit) => cubit.load(),
    expect: () => <ViewState<UserEntity>>[
      const ViewLoading<UserEntity>(),
      const ViewData<UserEntity>(FakeData.mockUser),
    ],
  );

  blocTest<ProfileCubit, ViewState<UserEntity>>(
    'emits Loading then Empty for a guest',
    build: () => ProfileCubit(FakeAuthRepository()),
    act: (ProfileCubit cubit) => cubit.load(),
    expect: () => <ViewState<UserEntity>>[
      const ViewLoading<UserEntity>(),
      const ViewEmpty<UserEntity>(),
    ],
  );

  blocTest<ProfileCubit, ViewState<UserEntity>>(
    'follows sign-out: Data then Empty',
    build: () => ProfileCubit(fakeAuth),
    act: (ProfileCubit cubit) async {
      await cubit.load();
      await Future<void>.delayed(Duration.zero);
      await fakeAuth.signOut();
    },
    expect: () => <ViewState<UserEntity>>[
      const ViewLoading<UserEntity>(),
      const ViewData<UserEntity>(FakeData.mockUser),
      const ViewEmpty<UserEntity>(),
    ],
  );

  blocTest<ProfileCubit, ViewState<UserEntity>>(
    'emits Error with the typed Failure when the auth stream fails',
    setUp: () => when(
      () => mockAuth.authStateChanges,
    ).thenAnswer((_) => Stream<UserEntity?>.error(const AuthFailure('boom'))),
    build: () => ProfileCubit(mockAuth),
    act: (ProfileCubit cubit) => cubit.load(),
    expect: () => <Matcher>[
      isA<ViewLoading<UserEntity>>(),
      isA<ViewError<UserEntity>>().having(
        (ViewError<UserEntity> e) => e.failure,
        'failure',
        isA<AuthFailure>(),
      ),
    ],
  );
}
