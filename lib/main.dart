import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather_app/views/home_page.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWeatherCubit(),
      child: Builder(
        builder:
            (context) => BlocBuilder<GetWeatherCubit, WeatherStates>(
              builder: (context, state) {
                return MaterialApp(
                  debugShowCheckedModeBanner: false,
                  theme: ThemeData(
                    colorScheme: ColorScheme.fromSwatch(
                      primarySwatch: getThemeColor(
                        BlocProvider.of<GetWeatherCubit>(
                          context,
                        ).weatherModel?.weatherCondition,
                      ),
                    ),
                  ),

                  home: HomePage(),
                );
              },
            ),
      ),
    );
  }
}

MaterialColor getThemeColor(String? condition) {
  if (condition == null) {
    return Colors.teal;
  }

  condition = condition.toLowerCase();

  if (condition.contains('sunny') || condition.contains('clear')) {
    return Colors.orange;
  } else if (condition.contains('partly cloudy') ||
      condition.contains('cloudy') ||
      condition.contains('overcast')) {
    return Colors.blueGrey;
  } else if (condition.contains('mist') ||
      condition.contains('fog') ||
      condition.contains('freezing fog')) {
    return Colors.grey;
  } else if (condition.contains('rain') ||
      condition.contains('drizzle') ||
      condition.contains('shower')) {
    return Colors.indigo;
  } else if (condition.contains('snow') ||
      condition.contains('blizzard') ||
      condition.contains('sleet') ||
      condition.contains('ice pellets')) {
    return Colors.lightBlue;
  } else if (condition.contains('thunder')) {
    return Colors.deepPurple;
  } else if (condition.contains('blowing')) {
    return Colors.blue;
  }

  return Colors.teal;
}
