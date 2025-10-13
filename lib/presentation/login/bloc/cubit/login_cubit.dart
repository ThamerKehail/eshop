import 'package:bloc/bloc.dart';
import 'package:eshop/app/app_prefs.dart';
import 'package:eshop/data/requests/login_request.dart';
import 'package:eshop/domain/models/authentication.dart';
import 'package:eshop/domain/usecase/login_usecase.dart';
import 'package:meta/meta.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginUseCase _loginUseCase;
  final AppPrefs _appPrefs;

  String _email = '';
  String _password = '';
  bool _isPasswordVisible = false;

  LoginCubit(this._loginUseCase, this._appPrefs) : super(LoginInitial());

  // Getters
  String get email => _email;
  String get password => _password;
  bool get isPasswordVisible => _isPasswordVisible;

  // Email validation
  bool _isEmailValid(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return email.isNotEmpty && emailRegex.hasMatch(email);
  }

  // Password validation
  bool _isPasswordValid(String password) {
    return password.isNotEmpty && password.length >= 6;
  }

  // Form validation
  bool _isFormValid() {
    return _isEmailValid(_email) && _isPasswordValid(_password);
  }

  // Update email
  void updateEmail(String email) {
    _email = email;
    _emitFormChanged();
  }

  // Update password
  void updatePassword(String password) {
    _password = password;
    _emitFormChanged();
  }

  // Toggle password visibility
  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    _emitFormChanged();
  }

  // Emit form changed state
  void _emitFormChanged() {
    emit(
      LoginFormChanged(
        email: _email,
        password: _password,
        isEmailValid: _isEmailValid(_email),
        isPasswordValid: _isPasswordValid(_password),
        isFormValid: _isFormValid(),
      ),
    );
  }

  // Login method
  Future<void> login() async {
    if (!_isFormValid()) {
      emit(
        LoginFailure(message: 'Please fill in all required fields correctly'),
      );
      return;
    }

    emit(LoginLoading());

    try {
      final loginRequest = LoginRequest(
        email: _email.trim(),
        password: _password,
      );

      final result = await _loginUseCase.call(loginRequest);

      result.fold(
        (failure) {
          emit(LoginFailure(message: failure.message));
        },
        (authentication) async {
          // Save login status and token to SharedPreferences
          await _appPrefs.setUserLoggedIn();
          await _appPrefs.setUserToken(authentication.token);

          emit(LoginSuccess(authentication: authentication));
        },
      );
    } catch (e) {
      emit(
        LoginFailure(message: 'An unexpected error occurred: ${e.toString()}'),
      );
    }
  }

  // Clear form
  void clearForm() {
    _email = '';
    _password = '';
    _isPasswordVisible = false;
    emit(LoginInitial());
  }

  // Reset to initial state
  void reset() {
    emit(LoginInitial());
  }

  // Logout method
  Future<void> logout() async {
    try {
      await _appPrefs.setUserLoggedOut();
      await _appPrefs.clear(); // This will clear all user data
      emit(LoginInitial());
    } catch (e) {
      // Handle logout error if needed
      emit(LoginFailure(message: 'Logout failed: ${e.toString()}'));
    }
  }
}
