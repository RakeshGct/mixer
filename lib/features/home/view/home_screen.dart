import 'package:flutter/material.dart';
import 'package:mixer/features/home/widgets/filter_row.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Mixer",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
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
      body: Column(
        // mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FiltersRow(),
          SizedBox(height: 200),
          Image.asset("assets/images/group_person.png"),
          SizedBox(height: 16),
          Text(
            "You’ve seen everyone nearby",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(left: 32, right: 32),
            child: Text(
              "No more profiles in your area. Check back later or expand your location to see more people",
              style: TextStyle(
                fontSize: 15,
                color: const Color.fromARGB(255, 82, 81, 81),
              ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              fixedSize: Size(200, 10),
            ),
            child: Text(
              "Adjust Location",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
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
