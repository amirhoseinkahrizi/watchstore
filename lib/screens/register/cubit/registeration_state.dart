part of 'registeration_cubit.dart';

@immutable
sealed class RegisterationState {}

final class RegisterationInitial extends RegisterationState {}

final class LoadingState extends RegisterationState {}

final class OkResponse extends RegisterationState {}

final class ErrorState extends RegisterationState {}

final class PickLocationState extends RegisterationState {
  final GeoPoint? geoPoint;
  PickLocationState({required this.geoPoint});
}

final class PickAndCropImagestate extends RegisterationState {}
