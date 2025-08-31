import 'package:flutter/material.dart';

import 'package:world_clk/services/WorldTime.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

// Class name is Loading();
class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  void setupworldtime() async {
    WorldTime instance = WorldTime(location: 'Delhi');
    await instance.getTime();

    //print('Time = $Time');
    // print(' location = $Location');
    Navigator.pushReplacementNamed(
      context,
      '/home',
      arguments: {
        'location': instance.location,
        'time': instance.time,
        'date': instance.date,
        'isdaytime': instance.isdaytime,
      },
    );
  }

  @override
  void initState() {
    super.initState();
    setupworldtime();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 190, 217, 239),
      body: Center(child: SpinKitWaveSpinner(color: Colors.white, size: 100.0)),
    );
  }
}
