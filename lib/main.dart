import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather_app/view/page/weather_state.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWeatherCubit(),
      child: Builder(
        builder: (context) => BlocBuilder<GetWeatherCubit, WeatherState>(
          builder: (context, state) {
            return MaterialApp(
              theme: ThemeData(
                useMaterial3: false,
                primarySwatch: getWeatherColor(
                  BlocProvider.of<GetWeatherCubit>(
                    context,
                  ).weatherModel?.weatherStateName,
                ),
              ),
              debugShowCheckedModeBanner: false,
              home: WeatherStatePage(),
            );
          },
        ),
      ),
    );
  }
}

MaterialColor getWeatherColor(String? condition) {
  if (condition == null) {
    return Colors.blue;
  }
  if (condition == "Sunny" || condition == "Clear") {
    return Colors.amber;
  } else if (condition == "Partly cloudy") {
    return Colors.lightBlue;
  } else if (condition == "Cloudy") {
    return Colors.blueGrey;
  } else if (condition == "Overcast") {
    return Colors.blueGrey;
  } else if (condition == "Mist") {
    return Colors.blueGrey;
  } else if (condition == "Patchy rain possible") {
    return Colors.cyan;
  } else if (condition == "Patchy snow possible") {
    return Colors.lightBlue;
  } else if (condition == "Patchy sleet possible") {
    return Colors.blue;
  } else if (condition == "Patchy freezing drizzle possible") {
    return Colors.cyan;
  } else if (condition == "Thundery outbreaks possible") {
    return Colors.deepPurple;
  } else if (condition == "Blowing snow") {
    return Colors.lightBlue;
  } else if (condition == "Blizzard") {
    return Colors.blue;
  } else if (condition == "Fog") {
    return Colors.blueGrey;
  } else if (condition == "Freezing fog") {
    return Colors.blueGrey;
  } else if (condition == "Patchy light drizzle") {
    return Colors.cyan;
  } else if (condition == "Light drizzle") {
    return Colors.cyan;
  } else if (condition == "Freezing drizzle") {
    return Colors.blueGrey;
  } else if (condition == "Heavy freezing drizzle") {
    return Colors.blueGrey;
  } else if (condition == "Patchy light rain") {
    return Colors.cyan;
  } else if (condition == "Light rain") {
    return Colors.cyan;
  } else if (condition == "Moderate rain at times") {
    return Colors.blue;
  } else if (condition == "Moderate rain") {
    return Colors.blue;
  } else if (condition == "Heavy rain at times") {
    return Colors.blue;
  } else if (condition == "Heavy rain") {
    return Colors.blue;
  } else if (condition == "Light freezing rain") {
    return Colors.blueGrey;
  } else if (condition == "Moderate or heavy freezing rain") {
    return Colors.blueGrey;
  } else if (condition == "Light sleet") {
    return Colors.lightBlue;
  } else if (condition == "Moderate or heavy sleet") {
    return Colors.blue;
  } else {
    return Colors.blue; // ✅ لون افتراضي في حالة مفيش تطابق
  }
}
