import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/core/theme/AppColors.dart';
import 'package:weather_app/feature/Weather/Presentation/controller/cubit/weather_cubit_cubit.dart';

class Weatherscreen extends StatefulWidget {
  const Weatherscreen({super.key});

  @override
  State<Weatherscreen> createState() => _WeatherscreenState();
}

class _WeatherscreenState extends State<Weatherscreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.white, AppColors.Sky_blue],
          begin: Alignment.bottomCenter,
          end: Alignment.center,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: BlocProvider(
            create: (context) => WeatherCubitCubit()..get_Weather(),
            child: BlocConsumer<WeatherCubitCubit, WeatherCubitState>(
              listener: (context, state) {},
              builder: (context, state) {
                if (state is WeatherCubitLoading) {
                  return Center(child: CircularProgressIndicator());
                }
                if (state is WeatherCubitSuccess) {
                  var data = state.data;
                  return Container(
                    height: 500,
                    width: double.infinity,
                    margin: EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      color: AppColors.container,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Image.asset(
                            "assets/images/web.png",
                            width: 200,
                            height: 150,
                          ),
                        ),
                        Text(
                          "${data.currentWeather.temperature}${data.currentWeatherUnits.temperature}",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 50,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 50),
                        Text("wind"),
                        Text(
                          "${data.currentWeather.windspeed} ${data.currentWeatherUnits.windspeed}",
                        ),

                        SizedBox(height: 30),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            foregroundColor: AppColors.buttonccolor,
                            elevation: 7,
                          ),
                          onPressed: () {
                            context.read<WeatherCubitCubit>().get_Weather();
                            // show short message
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Refreshing weather data... 🌤️'),
                                duration: Duration(seconds: 1),
                              ),
                            );
                          },
                          child: Icon(
                            Icons.refresh,
                            color: Colors.black,
                            size: 30,
                          ),
                        ),
                      ],
                    ),
                  );
                }
                return Container();
              },
            ),
          ),
        ),
      ),
    );
  }
}
