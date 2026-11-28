part of 'auth_cubit.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class LoadingState extends AuthState {}

final class VerifyIsRegistredCodeState extends AuthState {}

final class VerifyIsNotRegistredCodeState extends AuthState {}

final class SendState extends AuthState {
  final String Number;
  SendState({required this.Number});
}

final class ErrorState extends AuthState {
  final dynamic errormsg;
  ErrorState({this.errormsg});
}

final class LogedinState extends AuthState {}

final class LogedOutState extends AuthState {}

final class TimerTickState extends AuthState {
  final int remainingSeconds;
  TimerTickState(this.remainingSeconds);
}

final class TimerCompletedState extends AuthState {}
