import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // <-- 1. IMPORT PACKAGE

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Map data = {};

  @override
  Widget build(BuildContext context) {
    // Only receive arguments the first time the widget is built
    if (data.isEmpty) {
      data = ModalRoute.of(context)!.settings.arguments as Map;
    }

    // -- STYLING LOGIC --
    String bgImage = data['isdaytime'] ? 'animeday.png' : 'animenight.png';
    // Adaptive text color for readability
    Color textColor = data['isdaytime'] ? Color(0xFF2d3436) : Colors.grey.shade300;
    // Adaptive button style
    ButtonStyle buttonStyle = ElevatedButton.styleFrom(
      backgroundColor: data['isdaytime'] ? Colors.white70 : Colors.black54,
      foregroundColor: textColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );

    return Scaffold(
      body: Stack(
        children: [
          // 1. BACKGROUND IMAGE
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/$bgImage'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          
          // 2. SCRIM FOR READABILITY (NEW!)
          Container(
            color: data['isdaytime'] 
                ? Colors.black.withOpacity(0.1) 
                : Colors.black.withOpacity(0.5),
          ),

          // 3. FOREGROUND CONTENT
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, // Center content vertically
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Spacer(flex: 2), // Pushes content down a bit
                
                // CHOOSE LOCATION BUTTON
                ElevatedButton.icon(
                  onPressed: () async {
                    dynamic result = await Navigator.pushNamed(context, '/location');
                    if (result != null) {
                      setState(() {
                        data = {
                          'time': result['time'],
                          'location': result['location'],
                          'date': result['date'],
                          'isdaytime': result['isdaytime'],
                        };
                      });
                    }
                  },
                  label: Text(
                    'Choose Location',
                    style: GoogleFonts.poppins(fontSize: 18.0),
                  ),
                  icon: const Icon(Icons.edit_location_alt_outlined),
                  style: buttonStyle, // Apply adaptive style
                ),
                
                const Spacer(flex: 3), // More space
                
                // LOCATION TEXT
                Text(
                  data['location'],
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins( // Using Poppins
                    fontSize: 48.0,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 20.0),
                
                // TIME TEXT
                Text(
                  data['time'],
                  style: GoogleFonts.spaceGrotesk( // Using Space Grotesk for time
                    fontSize: 72.0,
                    letterSpacing: 3.0,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 10.0),
                
                // DATE TEXT
                Text(
                  data['date'],
                  style: GoogleFonts.poppins(
                    fontSize: 16.0,
                    color: textColor.withOpacity(0.8), // Slightly transparent
                  ),
                ),
                
                const Spacer(flex: 4), // Pushes everything up from the bottom
              ],
            ),
          ),
        ],
      ),
    );
  }
}