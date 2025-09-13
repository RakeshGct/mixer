import 'package:flutter/material.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Edit Profile",
          style: TextStyle(fontWeight: FontWeight.w600, color: Colors.black),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.remove_red_eye_outlined,
              color: Colors.black,
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Photos Grid
            Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: 6,
                itemBuilder: (context, index) {
                  return Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(8),
                      image: DecorationImage(
                        image: AssetImage("assets/images/user${index + 1}.png"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: EdgeInsets.only(left: 16, right: 16),
              child: Text(
                "Your details",
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
              ),
            ),
            // Profile details list
            Padding(
              padding: EdgeInsets.all(16),
              child: ListView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  buildListTile(Icons.person, "About me (Bio)"),
                  buildListTile(Icons.search, "What are you looking for?"),
                  buildListTile(Icons.male, "Gender"),
                  buildListTile(Icons.cake, "Birthday (Age)"),
                  buildListTile(Icons.height, "Height"),
                  buildListTile(Icons.favorite, "Interested in?"),
                  buildListTile(Icons.wc, "Sexuality"),
                  buildListTile(Icons.people, "Relationship"),
                  buildListTile(Icons.flag, "Ethnicity"),
                  buildListTile(Icons.no_drinks, "Drinks"),
                  buildListTile(Icons.smoking_rooms, "Smoking"),
                  buildListTile(Icons.menu_book, "My Journals"),
                  buildListTile(Icons.church, "Religious Beliefs"),
                  buildListTile(Icons.account_balance, "Political Views"),
                  buildListTile(Icons.hiking, "Interests and Hobbies"),
                  buildListTile(Icons.checklist, "Values & Lifestyle"),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Bottom Card
            Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F2FA),
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Text(
                      "Discover your Perfect Match",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF5E1053),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Image.asset("assets/images/group_person1.png"),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF5E1053),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        minimumSize: const Size(double.infinity, 50),
                      ),
                      onPressed: () {},
                      child: const Text(
                        "Take the quiz again",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildListTile(IconData icon, String title) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: Colors.grey[700]),
          title: Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () {},
        ),
        const Divider(height: 1),
      ],
    );
  }
}
