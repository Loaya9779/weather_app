import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/main.dart';
import 'package:weather_app/model/weather_model.dart';

class WeatherBody extends StatelessWidget {
  const WeatherBody({super.key});
  @override
  Widget build(BuildContext context) {
    WeatherModel weatherModel = BlocProvider.of<GetWeatherCubit>(
      context,
    ).weatherModel!;
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            getWeatherColor(weatherModel.weatherStateName),
            getWeatherColor(weatherModel.weatherStateName)[300]!,
            getWeatherColor(weatherModel.weatherStateName)[50]!,
          ],
        ),
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            weatherModel.cityName,
            style: const TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          Text(
            "updated at: ${weatherModel.date.hour}:${weatherModel.date.minute}",
            style: TextStyle(
              fontSize: 18,
              color: const Color.fromARGB(255, 53, 53, 53),
            ),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(
                "HTTPS:${weatherModel.image.toString()}",
                scale: 0.5,
              ),
              SizedBox(width: 30),
              Text(
                '${weatherModel.temp}°C',
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 30),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Max: ${weatherModel.maxTemp}°C',
                    style: const TextStyle(
                      fontSize: 18,
                      color: Color.fromARGB(255, 64, 64, 64),
                    ),
                  ),
                  Text(
                    'Min: ${weatherModel.minTemp}°C',
                    style: const TextStyle(
                      fontSize: 18,
                      color: Color.fromARGB(255, 63, 63, 63),
                    ),
                  ),
                ],
              ),
            ],
          ),
          Text(
            weatherModel.weatherStateName,
            style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
