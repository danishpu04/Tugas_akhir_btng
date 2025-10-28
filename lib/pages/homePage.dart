import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffdfdfd),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true, // logo di tengah
        title: Image.asset(
          'assets/images/logo.png',
          height: 60,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Hallo Danish!",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Mau masak apa hari ini?",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(50),
                    child: Image.asset(
                      'assets/images/profile.jpg', // pastikan file ini ada
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 25),

              // 🔹 Menu (Bakso, Ramen, Pizza, Taco)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  buildMenuItem('assets/icons/bakso.png', 'Bakso', true),
                  buildMenuItem('assets/icons/ramen.png', 'Ramen', false),
                  buildMenuItem('assets/icons/pizza.png', 'Pizza', false),
                  buildMenuItem('assets/icons/taco.png', 'Taco', false),
                ],
              ),
              const SizedBox(height: 25),

              // 🔹 Text "Recommended"
              const Text(
                "Recommended",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 10),

              // 🔹 List Horizontal (Card Makanan)
              Expanded(
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 2,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 15),
                      child: Card(
                        color: index == 0
                            ? const Color(0xff47B39C)
                            : const Color(0xffF4A623),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: SizedBox(
                          width: 180,
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Spacer(),
                                    const Text(
                                      "Nasi Goreng Spesial\nKhas Ngawi",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Row(
                                      children: const [
                                        Icon(Icons.star,
                                            size: 16, color: Colors.yellow),
                                        Icon(Icons.star,
                                            size: 16, color: Colors.yellow),
                                        Icon(Icons.star,
                                            size: 16, color: Colors.yellow),
                                        Icon(Icons.star,
                                            size: 16, color: Colors.yellow),
                                        Icon(Icons.star_half,
                                            size: 16, color: Colors.yellow),
                                      ],
                                    ),
                                    const SizedBox(height: 10),
                                    Row(
                                      children: const [
                                        Icon(Icons.timer,
                                            size: 16, color: Colors.white),
                                        SizedBox(width: 4),
                                        Text(
                                          "5 Min",
                                          style: TextStyle(color: Colors.white),
                                        ),
                                        SizedBox(width: 15),
                                        Icon(Icons.local_fire_department,
                                            size: 16, color: Colors.white),
                                        SizedBox(width: 4),
                                        Text(
                                          "5 Min",
                                          style: TextStyle(color: Colors.white),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              // Gambar nasi goreng di tengah-tengah
                              Align(
                                alignment: const Alignment(0, -0.75),
                                child: Image.asset(
                                  'assets/images/nasi-goreng.png',
                                  width: 190, // agak besar biar proporsional
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget untuk item menu
  Widget buildMenuItem(String asset, String label, bool selected) {
    return Column(
      children: [
        Image.asset(asset, width: 40),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            color: selected ? Colors.red : Colors.grey,
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}
