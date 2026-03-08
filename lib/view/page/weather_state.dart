import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather_app/view/page/search_page.dart';
import 'package:weather_app/view/widget/no_weather_body.dart';
import 'package:weather_app/view/widget/weather_body.dart';

class WeatherStatePage extends StatelessWidget {
  const WeatherStatePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('WeatherState', style: TextStyle(fontSize: 24)),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, size: 28),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const SearchPage()),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<GetWeatherCubit, WeatherState>(
        builder: (context, state) {
          if (state is NoWeatherStates) {
            return const NoWeatherBody();
          } else if (state is Weatherloaded) {
            return WeatherBody();
          } else {
            return Center(
              child: Text(
                "oops, something went wrong",
                style: TextStyle(fontSize: 20),
                textAlign: TextAlign.center,
              ),
            );
          }
        },
      ),
    );
  }
}
