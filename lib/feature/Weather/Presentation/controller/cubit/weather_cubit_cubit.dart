import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:weather_app/feature/Weather/Presentation/controller/cubit/Weather_model.dart';

part 'weather_cubit_state.dart';

class WeatherCubitCubit extends Cubit<WeatherCubitState> {
  WeatherCubitCubit() : super(WeatherCubitInitial());

  Future<WeatherModel> get_Weather() async {
    var dio = Dio();
    emit(WeatherCubitLoading());
    try {
      var res = await dio.get(
        "https://api.open-meteo.com/v1/forecast?latitude=30.0444&longitude=31.2357&current_weather=true",
      );
      print(res.data);
      var data = WeatherModel.fromJson(res.data);
      emit(WeatherCubitSuccess(data));
      return data;
    } catch (e) {
      emit(WeatherCubitFailure());
      throw e;
    }
  }
}
