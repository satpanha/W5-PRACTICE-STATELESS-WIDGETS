import 'package:flutter/material.dart';
// import 'package:iconapp/activities/main.dart';
// import 'package:iconapp/exercise1/main.dart';
// import 'package:iconapp/exercise2/main.dart';
// import 'package:iconapp/exercise3/main.dart';
// import 'package:iconapp/exercise3/main.dart';
import 'package:iconapp/exercise4/main.dart';

void main() {
  // runApp( MyApp());
  // runApp( CustomButton());
  // runApp(Productcard());

  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    // home: ProductCardPage(),
    home: WeatherForecastPage(),
  ));

}