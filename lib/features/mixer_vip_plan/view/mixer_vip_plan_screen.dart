import 'package:flutter/material.dart';

class MixerVipPlanScreen extends StatelessWidget {
  const MixerVipPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color.fromARGB(255, 246, 230, 179), Colors.white],
            stops: [0.0, 0.4],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Mixer",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Image.asset("assets/images/cancel.png"),
                  ],
                ),
                // Title
                SizedBox(height: 25),
                Text(
                  "Level Up Your Mixer Experience",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF5B3700),
                  ),
                ),
                SizedBox(height: 35),
                Text("Select a plan"),
                SizedBox(height: 25),
                // Plans
                IntrinsicHeight(
                  child: Row(
                    children: [
                      Expanded(
                        child: _planCard(
                          "Mixer",
                          "All of the below",
                          "assets/images/frame2.png",
                          "\$24.99",
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: _planCard(
                          "Mixer VIP",
                          "Mixer + VIP seating, food & beverages",
                          "assets/images/frame1.png",
                          "\$99.99",
                          selected: true,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                // Features
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 15),

                      FeaturesCard(
                        title: "Included with Mixer VIP",
                        features: [
                          "Unlimited Likes",
                          "See who liked you",
                          "Find people with wide range",
                          "Access to events",
                          "VIP seating, food & beverages",
                        ],
                      ),
                    ],
                  ),
                ),
                Spacer(),
                // Continue button
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding:
                          EdgeInsets.zero, // remove default background padding
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                    ),
                    onPressed: () {},
                    child: Ink(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color.fromRGBO(169, 111, 24, 1),

                            Color.fromRGBO(213, 147, 49, 1),
                          ],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Container(
                        alignment: Alignment.center,
                        constraints: const BoxConstraints(
                          minHeight: 50,
                          minWidth: double.infinity,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset("assets/images/frame3.png"),
                            const Text(
                              "Continue — \$99.99 total",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Text(
                  'By continuing, you agree to be charged, with auto-renewal until canceled in App Store settings. Under Mixer’s Terms.',
                  style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _planCard(
    String title,
    String description,
    String iconLocation,
    String price, {
    bool selected = false,
  }) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(
          color: selected
              ? const Color.fromRGBO(255, 229, 190, 1)
              : const Color.fromRGBO(239, 239, 239, 1),

          width: 1,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              Image.asset(iconLocation),
            ],
          ),

          Text(
            price,
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: title == "Mixer" ? Color(0xFF5E1053) : Color(0xFFA16000),
            ),
          ),
          SizedBox(height: 15),
          Spacer(),
          Text(description, style: TextStyle(fontSize: 15)),
        ],
      ),
    );
  }
}

class FeaturesCard extends StatelessWidget {
  final String title;
  final List<String> features;

  const FeaturesCard({super.key, required this.title, required this.features});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: const Color.fromRGBO(179, 1, 66, 0.31)),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20), // leave space for title
              ...features.map((feature) => _buildFeature(feature)).toList(),
            ],
          ),
        ),

        // Title container
        Positioned(
          top: -12,
          left: 0,
          right: 0,
          child: Align(
            alignment: Alignment.topCenter,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color.fromRGBO(179, 1, 66, 0.31),
                ),
              ),
              child: Text(
                title,
                style: const TextStyle(color: Colors.black87, fontSize: 14),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFeature(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          const Icon(Icons.check, color: Color(0xFFBB6F00), size: 18),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
