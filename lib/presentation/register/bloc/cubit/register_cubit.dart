import 'package:bloc/bloc.dart';
import 'package:eshop/data/requests/register_request.dart';
import 'package:eshop/domain/models/authentication.dart';
import 'package:eshop/domain/usecase/register_usecase.dart';
import 'package:meta/meta.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final RegisterUseCase _registerUseCase;

  String _firstName = '';
  String _lastName = '';
  String _email = '';
  String _password = '';
  bool _isPasswordVisible = false;

  RegisterCubit(this._registerUseCase) : super(RegisterInitial());

  // Getters
  String get firstName => _firstName;
  String get lastName => _lastName;
  String get email => _email;
  String get password => _password;
  bool get isPasswordVisible => _isPasswordVisible;

  // First name validation
  bool _isFirstNameValid(String firstName) {
    return firstName.isNotEmpty && firstName.length >= 2;
  }

  // Last name validation
  bool _isLastNameValid(String lastName) {
    return lastName.isNotEmpty && lastName.length >= 2;
  }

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
    return _isFirstNameValid(_firstName) &&
        _isLastNameValid(_lastName) &&
        _isEmailValid(_email) &&
        _isPasswordValid(_password);
  }

  // Update first name
  void updateFirstName(String firstName) {
    _firstName = firstName;
    _emitFormChanged();
  }

  // Update last name
  void updateLastName(String lastName) {
    _lastName = lastName;
    _emitFormChanged();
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
      RegisterFormChanged(
        firstName: _firstName,
        lastName: _lastName,
        email: _email,
        password: _password,
        isFirstNameValid: _isFirstNameValid(_firstName),
        isLastNameValid: _isLastNameValid(_lastName),
        isEmailValid: _isEmailValid(_email),
        isPasswordValid: _isPasswordValid(_password),
        isFormValid: _isFormValid(),
      ),
    );
  }

  // Register method
  Future<void> register() async {
    if (!_isFormValid()) {
      emit(
        RegisterFailure(
          message: 'Please fill in all required fields correctly',
        ),
      );
      return;
    }

    emit(RegisterLoading());

    try {
      // Combine first and last name for the API
      final fullName = '${_firstName.trim()} ${_lastName.trim()}';

      final registerRequest = RegisterRequest(
        name: fullName,
        email: _email.trim(),
        password: _password,
      );

      final result = await _registerUseCase.call(registerRequest);

      result.fold(
        (failure) {
          emit(RegisterFailure(message: failure.message));
        },
        (authentication) {
          emit(RegisterSuccess(authentication: authentication));
        },
      );
    } catch (e) {
      emit(
        RegisterFailure(
          message: 'An unexpected error occurred: ${e.toString()}',
        ),
      );
    }
  }

  // Clear form
  void clearForm() {
    _firstName = '';
    _lastName = '';
    _email = '';
    _password = '';
    _isPasswordVisible = false;
    emit(RegisterInitial());
  }

  // Reset to initial state
  void reset() {
    emit(RegisterInitial());
  }
}
