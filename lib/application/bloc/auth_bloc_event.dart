part of 'auth_bloc_bloc.dart';

@freezed
class AuthBlocEvent with _$AuthBlocEvent {
  const factory AuthBlocEvent.sendOtp({
    required String phone,
  }) = _SendOtp;

  const factory AuthBlocEvent.verifyOtp({
    required String otp,
  }) = _VerifyOtp;
}
