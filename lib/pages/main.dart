import 'package:flutter/material.dart';
import 'package:world_clk/pages/home.dart';
import 'package:world_clk/pages/loadingpage.dart';
import 'package:world_clk/pages/choose_location.dart';

void main() => runApp(
  MaterialApp(
    initialRoute: '/',

    routes: {
      '/': (context) => Loading(),
      '/home': (context) => Home(),
      /* herethe Loading(), Home(),ChooseLocation(), 
                                       these are the class names thats why it is i capital */
      '/location': (context) => ChooseLocation(),
    },
  ),
);
