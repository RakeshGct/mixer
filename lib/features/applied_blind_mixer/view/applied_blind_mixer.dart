import 'package:flutter/material.dart';

class AppliedBlindMixer extends StatelessWidget {
  const AppliedBlindMixer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Blind Mixer",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset("assets/images/icon1.png"),
          ),
        ],
      ),
      body: Center(
        child: Column(
          children: [
            Padding(padding: EdgeInsets.only(top: 35)),
            Image.asset("assets/images/coffee.png"),
            SizedBox(height: 16),
            Text(
              "Upcoming Blind Date",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(left: 32, right: 32),
              child: Text(
                "Let Mixer surprise you with a match.",
                style: TextStyle(
                  fontSize: 15,
                  color: const Color.fromARGB(255, 82, 81, 81),
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 20),
            Align(
              alignment: Alignment.center,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 4,
                  horizontal: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color.fromRGBO(255, 239, 240, 1),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset("assets/images/frame4.png"),
                    Text(
                      "September 28 - 10 PM",
                      style: const TextStyle(
                        color: Color(0xFF44464B),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Spacer(),
            Text(
              "Sign Up • Smart Match • Blind Date",
              style: TextStyle(
                fontSize: 15,
                color: Color(0xFF5E1053),
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(16),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                    side: const BorderSide(color: Color(0xFFECD3E8), width: 1),
                  ),
                  elevation: 0,
                ),
                onPressed: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset("assets/images/check.png"),
                    const SizedBox(width: 8),
                    const Text(
                      "Applied for Blind Mixer",
                      style: TextStyle(
                        color: Color(0xFF5E1053), // text in purple
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 6,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(
              icon: Image.asset("assets/images/Mixer.png"),
              label: "",
            ),
            BottomNavigationBarItem(
              icon: Image.asset("assets/images/Your-Mix.png"),
              label: "",
            ),
            BottomNavigationBarItem(
              icon: Image.asset("assets/images/Events.png"),
              label: "",
            ),
            BottomNavigationBarItem(
              icon: Image.asset("assets/images/Blind-Mix.png"),
              label: "",
            ),
            BottomNavigationBarItem(
              icon: Image.asset("assets/images/Profile.png"),
              label: "",
            ),
          ],
        ),
      ),
    );
  }
}
