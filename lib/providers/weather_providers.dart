import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/city.dart';
import '../models/weather.dart';
import '../repo/weather_repo.dart';

final dioProvider = Provider<Dio>((ref) => Dio());

final weatherRepoProvider = Provider<WeatherRepo>((ref) {
  final dio = ref.watch(dioProvider);
  return WeatherRepo(dio);
});

class CityNotifier extends Notifier<City> {
  @override
  City build() => City.cities.first; // Cairo

  void selectCity(City city) {
    state = city;
  }
}

final selectedCityProvider = NotifierProvider<CityNotifier, City>(
  CityNotifier.new,
);

final weatherProvider = FutureProvider<Weather>(
  (ref) {
    final city = ref.watch(selectedCityProvider);
    final weatherRepo = ref.watch(weatherRepoProvider);
    return weatherRepo.getWeather(city.latitude, city.longitude);
  },
  retry: (retryCount, error) => null,
);