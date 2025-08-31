import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Class name is Home();
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Map data = {};

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      data = ModalRoute.of(context)!.settings.arguments as Map;
    }

    print(data);

    String bgImage =
        data['isdaytime'] ? 'daywalpaper.png' : 'nightwalpapeer.png';
    Color Textcolor =
        data['isdaytime']
            ? const Color.fromARGB(255, 204, 228, 247)
            : Colors.grey.shade300;

    ButtonStyle buttonStyle = ElevatedButton.styleFrom(
      backgroundColor: data['isdaytime'] ? Colors.white70 : Colors.black54,
    );
    return Scaffold(
      body: Stack(
        // in stack widgets is layered
        children: [
          // Background image fills entire screen
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/$bgImage'),
                fit: BoxFit.cover, // cover the entire background
              ),
            ),
          ),
          Container(
            color:
                data['isdaytime']
                    ? Colors.black.withAlpha(1)
                    : Colors.black.withAlpha(5),
          ),

          // Foreground content on top of background
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              children: [
                SafeArea(
                  child: Text(
                    'WORLD CLOCK',
                    style: GoogleFonts.spaceGrotesk(
                      fontWeight: FontWeight.bold,
                      fontSize: 45.0,
                      color: const Color.fromARGB(255, 5, 7, 8),
                    ),
                  ),
                ),
                SizedBox(height: 34),

                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      data['time'],
                      style: GoogleFonts.lato(fontSize: 60.0, color: Textcolor),
                    ),
                  ],
                ),
                SizedBox(height: 30.0),
                Text(
                  data['location'],
                  style: GoogleFonts.lexend(
                    fontSize: 70.0,
                    letterSpacing: 3.0,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 20.0),
                Text(
                  data['date'],
                  style: GoogleFonts.abel(
                    fontSize: 23.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                ElevatedButton.icon(
                  onPressed: () async {
                    dynamic result = await Navigator.pushNamed(
                      context,
                      '/location',
                    );
                    setState(() {
                      //updating Map data;
                      data = {
                        'time': result['time'],
                        'location': result['location'],
                        'date': result['date'],
                        'isdaytime': result['isdaytime'],
                      };
                    });
                  },
                  style: buttonStyle,
                  label: Text(
                    'Choose location',
                    style: GoogleFonts.poppins(fontSize: 20.0),
                  ),
                  icon: Icon(Icons.edit_location_alt_outlined),
                ),
                Spacer(flex: 4),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
/*/  * import 'package:flutter/material.dart';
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
} */