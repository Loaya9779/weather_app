import 'package:weather_app/model/weather_model.dart';

class WeatherState {}

class NoWeatherStates extends WeatherState {}

class Weatherloaded extends WeatherState {
  final WeatherModel weatherModel;
  Weatherloaded(this.weatherModel);
}

class WeatherFailure extends WeatherState {
  final String errorMessage;
  WeatherFailure(this.errorMessage);
}
