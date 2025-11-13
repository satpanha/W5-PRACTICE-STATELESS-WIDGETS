import 'package:flutter/material.dart';

class WeatherForecastPage extends StatelessWidget {
  const WeatherForecastPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cities = [
      WeatherInfo(
        city: 'Phnom Penh',
        minTemp: 18,
        maxTemp: 31,
        currentTemp: 12.2,
        imagePath: 'assets/ex4/cloudy.png',
        colors: [Colors.blue, Colors.purple],
      ),
      WeatherInfo(
        city: 'Paris',
        minTemp: 10,
        maxTemp: 25,
        currentTemp: 22.2,
        imagePath: 'assets/ex4/sunnyCloudy.png',
        colors: [Colors.teal, Colors.greenAccent],
      ),
      WeatherInfo(
        city: 'Rome',
        minTemp: 18,
        maxTemp: 40,
        currentTemp: 45.2,
        imagePath: 'assets/ex4/sunny.png',
        colors: [Colors.pinkAccent, Colors.redAccent],
      ),
      WeatherInfo(
        city: 'Toulouse',
        minTemp: 18,
        maxTemp: 40,
        currentTemp: 45.2,
        imagePath: 'assets/ex4/veryCloudy.png',
        colors: [Colors.orange, Colors.deepOrangeAccent],
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather Forecast'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: cities.length,
          itemBuilder: (context, index) {
            return WeatherCard(info: cities[index]);
          },
        ),
      ),
    );
  }
}

class WeatherInfo {
  final String city;
  final double minTemp;
  final double maxTemp;
  final double currentTemp;
  final String imagePath;
  final List<Color> colors;

  WeatherInfo({ required this.city, required this.minTemp, required this.maxTemp, required this.currentTemp, required this.imagePath, required this.colors});
  
}

class WeatherCard extends StatelessWidget {
  final WeatherInfo info;

  const WeatherCard({super.key, required this.info});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: PhysicalModel(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        elevation: 6,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: info.colors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 25,
                      backgroundColor: Colors.white.withOpacity(0.3),
                      child: ClipOval(
                        child: Image.asset(
                          info.imagePath,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          info.city,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Min: ${info.minTemp}°C',
                          style: const TextStyle(color: Colors.white70),
                        ),
                        Text(
                          'Max: ${info.maxTemp}°C',
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ],
                ),
                Text(
                  '${info.currentTemp.toStringAsFixed(1)}°C',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
