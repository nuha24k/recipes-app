import 'package:flutter_bloc/flutter_bloc.dart';
import 'splash_event.dart';
import 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc() : super(SplashInitial()) {
    on<SplashStarted>(_onSplashStarted);
    on<SplashLoginWithGooglePressed>(_onLoginWithGooglePressed);
    on<SplashLoginWithApplePressed>(_onLoginWithApplePressed);
  }

  void _onSplashStarted(SplashStarted event, Emitter<SplashState> emit) async {
    // You could add initial checks here if needed, like user token check
  }

  void _onLoginWithGooglePressed(SplashLoginWithGooglePressed event, Emitter<SplashState> emit) async {
    emit(SplashLoading());
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    emit(const SplashSuccess(message: 'Google login successful!'));
  }

  void _onLoginWithApplePressed(SplashLoginWithApplePressed event, Emitter<SplashState> emit) async {
    emit(SplashLoading());
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    emit(const SplashSuccess(message: 'Apple login successful!'));
  }
}
