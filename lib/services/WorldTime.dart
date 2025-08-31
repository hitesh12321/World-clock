import 'dart:core';


import 'package:http/http.dart';
import 'dart:convert';
import 'package:intl/intl.dart';

// Class name is WorldTime();
class WorldTime {
  String time = "";
  String date = '';
  String location = "";
  String flag = "";
  bool isdaytime = true;
  double latitude = 0;
  double longnitude = 0;

  // Constructor;

  WorldTime({required this.location});

  Future<void> getTime() async {
   // String time1;
    // Get coordinates from Nominatim
    try {
      Response getlocationaxis = await get(
        Uri.parse(
          'https://nominatim.openstreetmap.org/search?q=$location&format=json',
        ),
        headers: {
          'User-Agent': 'FlutterApp/1.0', // Required by Nominatim
        },
      );

      List data1 = jsonDecode(getlocationaxis.body) ?? 'null data1';
      //print("data1 = $data1");

      latitude = double.parse(data1[0]['lat']);
      longnitude = double.parse(data1[0]['lon']);

      // Now get time info using IPGeolocation API
      Response response = await get(
        Uri.parse(
          'https://api.ipgeolocation.io/timezone?apiKey=19f8a71df0bf4bbca72b286f31c98ca8&lat=$latitude&long=$longnitude',
        ),
        // Uri.parse('https://api.ipgeolocation.io/timezone?apiKey=YOUR_API_KEY&lat=35.6895&long=139.6917') // Tokyo
        // 'https://api.ipgeolocation.io/timezone?apiKey=...&lat=$latitude&long=$longnitude'

        //jb tk json resource (api) nhi mil jata baki sbhi tasks hold pr rahinge
      );
      //this body property is the actual string which we get from the jso API
      Map data2 =
          jsonDecode(response.body) ??
          'null data2'; // here we decode the json body after importing the dart:convert

      //print("data2 = $data2");
      //print('Keys in data2: ${data2.keys}');
      // print("longnitude = $longnitude and latitude = $latitude");
      //print(location);
     // String timezoneOffset = data2['timezone_offset'].toString();
      String datetime = data2['date_time'];

      // time1 = datetime.substring(11, 19);
      date = datetime.substring(0, 10); 
      DateTime now = DateTime.parse(datetime); //here we applyning the inbuild dateTime class  and using a function into datetime string 

      isdaytime = now.hour > 6 && now.hour < 19 ? true : false;

      time = DateFormat.jm().format(now); //changing time to 12 hour mode

      //print(" time = $time");

      //flag = data2['country_flag']; not available
    } catch (e) {
      print('Error in getTime(): $e');
    }
  }
}
