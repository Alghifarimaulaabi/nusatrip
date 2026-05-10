import 'package:flutter/material.dart';
import '../pages/home_page.dart';
import '../pages/login.dart';
import '../pages/firstPage.dart';
import '../pages/all_destination.dart';
import '../pages/form_pemesanan.dart';

class AppRoutes {
  static const home = '/';
  static const login = '/login';
  static const firstPage = '/frist';
  static const destinasiPage = '/destinasi';
  static const bookingPage = '/booking';

  static Map<String, WidgetBuilder> routes = {
    home: (context) => HomePage(),
    login: (context) => LoginPage(),
    firstPage: (context) => Firstpage(),
    destinasiPage: (context) => Destinasipage(),
    bookingPage: (context) => BookingPage(),
  };
}