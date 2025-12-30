import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_bloc_event.dart';
part 'auth_bloc_state.dart';
part 'auth_bloc_bloc.freezed.dart';

class AuthBloc extends Bloc<AuthBlocEvent, AuthBlocState> {
  static const String mockOtp = '123456';

  AuthBloc() : super(const AuthBlocState.initial()) {
    on<_SendOtp>(_onSendOtp);
    on<_VerifyOtp>(_onVerifyOtp);
  }

  Future<void> _onSendOtp(
    _SendOtp event,
    Emitter<AuthBlocState> emit,
  ) async {
    if (event.phone.length != 10) {
      emit(const AuthBlocState.failure('Enter valid mobile number'));
      return;
    }

    emit(const AuthBlocState.loading());
    await Future.delayed(const Duration(seconds: 1));
    emit(const AuthBlocState.otpSent());
  }

  Future<void> _onVerifyOtp(
    _VerifyOtp event,
    Emitter<AuthBlocState> emit,
  ) async {
    emit(const AuthBlocState.loading());
    await Future.delayed(const Duration(milliseconds: 800));

    if (event.otp.trim() == mockOtp) {
      emit(const AuthBlocState.success());
    } else {
      emit(const AuthBlocState.failure('Invalid OTP'));
    }
  }
}
