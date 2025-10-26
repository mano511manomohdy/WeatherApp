part of 'weather_cubit_cubit.dart';

@immutable
sealed class WeatherCubitState {}

final class WeatherCubitInitial extends WeatherCubitState {}

final class WeatherCubitLoading extends WeatherCubitState {}

final class WeatherCubitSuccess extends WeatherCubitState {
  final WeatherModel data;
  WeatherCubitSuccess(this.data);
}

final class WeatherCubitFailure extends WeatherCubitState {}
