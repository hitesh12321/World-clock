import 'package:flutter/material.dart';
import 'package:world_clk/services/WorldTime.dart';

class ChooseLocation extends StatefulWidget {
  const ChooseLocation({super.key});

  @override
  State<ChooseLocation> createState() => _ChooseLocationState();
}

class _ChooseLocationState extends State<ChooseLocation> {
  int counter = 0;

  List<WorldTime> locations = [
    WorldTime(location: 'London'),
    WorldTime(location: 'New York'),
    WorldTime(location: 'Tokyo'),
    WorldTime(location: 'Sydney'),
    WorldTime(location: 'Moscow'),
    WorldTime(location: 'Dubai'),
    WorldTime(location: 'China'),
    WorldTime(location: 'Paris'),
    WorldTime(location: 'Los Angeles'),
    WorldTime(location: 'Delhi'),
    WorldTime(location: 'Kolkata'),
    WorldTime(location: 'Cairo'),

    WorldTime(location: 'Nairobi'),

    WorldTime(location: 'Johannesburg'),

    WorldTime(location: 'Lagos'),
  ];

  void updatetime(index) async {
    WorldTime instance = locations[index];

    await instance.getTime();
    Navigator.pop(context, {
      'location': instance.location,
      'time': instance.time,
      'date': instance.date,
      'isdaytime': instance.isdaytime,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        title: Text('CHOOSE LOCATION'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 168, 180, 189),
      ),
      body: ListView.builder(
        itemCount: locations.length,
        itemBuilder: (BuildContext context, int index) {
          return Card(
            child: ListTile(
              onTap: () {
                updatetime(index);
              },
              title: Text(locations[index].location),
            ),
          );
        },
      ),
    );
  }
}
