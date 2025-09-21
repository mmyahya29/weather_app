import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'weather.dart';
import 'package:http/http.dart' as http;

final weatherNotifierProvider = StateNotifierProvider.autoDispose<WeatherNotifier, WeatherResponse>(
      (ref) => WeatherNotifier(ref),
  name: "weatherNotifier",
);

class WeatherNotifier extends StateNotifier<WeatherResponse> {

  final AutoDisposeStateNotifierProviderRef _ref;
  WeatherNotifier(this._ref) : super(WeatherResponse());

  bool hrly=true;

  void switchWeekly(){
    hrly=false;
    _ref.refresh(weatherResponseProvider);
    print(hrly);
  }

  void switchHourly(){
    hrly=true;
    _ref.refresh(weatherResponseProvider);
    print(hrly);
  }

  String city = 'Lahore';

  void changeCity(String seeti) {
    city = seeti;
    _ref.refresh(weatherResponseProvider);
  }

  Future<WeatherResponse> fetchData() async {
    print(city);
    final url = Uri.parse('https://api.openweathermap.org/data/2.5/forecast?q=$city&appid=7124ebd1b028fff8adbaa8a20155e3c1&units=metric&days=1');
    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print(data); // Optionally print the data for debugging
        WeatherResponse weatherResponse = WeatherResponse.fromJson(data as Map<String, dynamic>);
        state = weatherResponse;
        return weatherResponse;
      } else {
        // Handle non-200 responses
        throw Exception('Failed to load data: ${response.statusCode}');
      }
    } catch (e) {
      // Handle exceptions
      throw Exception('Error: $e');
    }
  }
}

final weatherResponseProvider = FutureProvider<WeatherResponse>((ref) async {
  return await ref.read(weatherNotifierProvider.notifier).fetchData();
});

// Filtered FutureProvider
final filteredHourlyResponseProvider = FutureProvider<WeatherResponse>((ref) async {
  final weatherResponse = await ref.read(weatherResponseProvider.future);
  final filteredData = weatherResponse.list?.where((data) {
    int? dt = data.dt;
    DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(dt! * 1000);
    return (dateTime.day == DateTime.now().day||dateTime.day == DateTime.now().day+1);
  }).toList();
  return WeatherResponse(
    city: weatherResponse.city,
    list: filteredData ?? [],
  );
});

// Filtered FutureProvider
final filteredWeeklyResponseProvider = FutureProvider<WeatherResponse>((ref) async {
  final weatherResponse = await ref.read(weatherResponseProvider.future);
  final filteredData = weatherResponse.list?.where((data) {
    int? dt = data.dt;
    DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(dt! * 1000);
    return (dateTime.hour >= DateTime.now().hour && dateTime.hour-3 <= DateTime.now().hour);
  }).toList();
  return WeatherResponse(
    city: weatherResponse.city,
    list: filteredData ?? [],
  );
});



final currentDataProvider = FutureProvider<WeatherDataList?>((ref) async {
  final weatherResponse = await ref.watch(weatherResponseProvider.future);
  if (weatherResponse.list != null) {
    for (WeatherDataList weatherData in weatherResponse.list!) {
      int? dt = weatherData.dt;
      DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(dt! * 1000);
      if (dateTime.hour >= DateTime.now().hour && dateTime.hour-3 <= DateTime.now().hour && dateTime.day == DateTime.now().day) {
        return weatherData;
      }
    }
  }
  return null;
});