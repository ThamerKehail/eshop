part of 'register_cubit.dart';

@immutable
sealed class RegisterState {}

final class RegisterInitial extends RegisterState {}

final class RegisterLoading extends RegisterState {}

final class RegisterSuccess extends RegisterState {
  final Authentication authentication;

  RegisterSuccess({required this.authentication});
}

final class RegisterFailure extends RegisterState {
  final String message;

  RegisterFailure({required this.message});
}

final class RegisterFormChanged extends RegisterState {
  final String firstName;
  final String lastName;
  final String email;
  final String password;
  final bool isFirstNameValid;
  final bool isLastNameValid;
  final bool isEmailValid;
  final bool isPasswordValid;
  final bool isFormValid;

  RegisterFormChanged({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.password,
    required this.isFirstNameValid,
    required this.isLastNameValid,
    required this.isEmailValid,
    required this.isPasswordValid,
    required this.isFormValid,
  });
}
