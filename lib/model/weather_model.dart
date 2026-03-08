class WeatherModel {
  final String cityName;
  final DateTime date;
  final String image;
  final double temp;
  final double maxTemp;
  final double minTemp;
  final String weatherStateName;

  WeatherModel({
    required this.cityName,
    required this.date,
    required this.image,
    required this.temp,
    required this.maxTemp,
    required this.minTemp,
    required this.weatherStateName,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> data) {
    final current = data['current'];
    final forecastDay = data['forecast']['forecastday'][0]['day'];

    return WeatherModel(
      cityName: data['location']['name'],
      date: DateTime.parse(current['last_updated']),
      image: current['condition']['icon'],
      temp: (current['temp_c']).toDouble(),
      maxTemp: (forecastDay['maxtemp_c']).toDouble(),
      minTemp: (forecastDay['mintemp_c']).toDouble(),
      weatherStateName: current['condition']['text'],
    );
  }
}
