# Live Weather App (Riverpod + Dio)

A Flutter application that fetches real-time weather data from the [Open-Meteo API](https://open-meteo.com/) using **Riverpod** for reactive state management and **Dio** for HTTP networking.

## Features

- **Live Weather Fetching**: Retrieves current temperature (`°C`) and wind speed (`km/h`) via Open-Meteo's free forecast endpoint.
- **Dynamic City Selection**: Switch between **Cairo**, **Amman**, **Riyadh**, **Dubai**, and **London** using a reactive `NotifierProvider`.
- **Automatic State Updates**: `weatherProvider` watches `selectedCityProvider`, automatically reloading weather data whenever the selected city changes without `setState` or `FutureBuilder`.
- **Manual Refresh & Error Recovery**: Includes an AppBar refresh button (`ref.invalidate(weatherProvider)`) and an offline/error view with a **Try again** button.
- **Dynamic Weather Icons**: Displays temperature-based icons for hot, mild, and cold conditions.

## Project Structure

```text
lib/
├── main.dart
├── models/
│   ├── city.dart
│   └── weather.dart
├── providers/
│   └── weather_providers.dart
├── repo/
│   └── weather_repo.dart
└── screens/
    └── weather_screen.dart