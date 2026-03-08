import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather_app/model/weather_model.dart';
import 'package:weather_app/service/weather_service.dart';

class GetWeatherCubit extends Cubit<WeatherState> {
  GetWeatherCubit() : super(NoWeatherStates());
  WeatherModel? weatherModel;
  Future<void> getWeather({required String cityName}) async {
    try {
      weatherModel = await WeatherService().getWeatherData(city: cityName);
      emit(Weatherloaded(weatherModel!));
    } catch (e) {
      emit(WeatherFailure(e.toString()));
    }
  }
}
