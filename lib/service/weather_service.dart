import 'package:dio/dio.dart';
import 'package:weather_app/model/weather_model.dart';

final Dio dio = Dio();

final String baseUrl = 'http://api.weatherapi.com/v1';
final String apiKey = '0195518fcc4c409f9f5152701262001';

class WeatherService {
  Future<WeatherModel> getWeatherData({required String city}) async {
    Response response = await dio.get(
      '$baseUrl/forecast.json?key=$apiKey&q=$city&days=1&aqi=no',
    );
    try {
      WeatherModel weatherModel = WeatherModel.fromJson(response.data);
      return weatherModel;
    } on DioException catch (e) {
      final String errorMessage =
          e.response?.data['error']['message'] ?? 'Unknown error occurred';
      throw Exception('Failed to load weather data: $errorMessage');
    } catch (e) {
      throw Exception('Failed to load weather data: $e');
    }
  }
}
