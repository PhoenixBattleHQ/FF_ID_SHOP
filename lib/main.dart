import 'package:flutter/material.dart';

void main() => runApp(const FFIDShop());

class FFIDShop extends StatelessWidget {
  const FFIDShop({super.key});

  static const bg = Color(0xFF070912);
  static const blue = Color(0xFF168BFF);
  static const purple = Color(0xFF873DFF);
  static const panel = Color(0xFF141A2B);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FF ID SHOP',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(
          primary: blue,
          secondary: purple,
        ),
      ),
      home: const ShopHome(),
    );
  }
}

class ShopHome extends StatefulWidget {
  const ShopHome({super.key});

  @override
  State<ShopHome> createState() => _ShopHomeState();
}

class _ShopHomeState extends State<ShopHome> {
  int tab = 0;

  final categories = [
    ['💎', 'Collectibles'],
    ['🎮', 'Gaming Gear'],
    ['⚡', 'Digital Items'],
    ['🔥', 'Featured'],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: tab,
          children: [
            home(),
            simplePage('CATEGORIES', Icons.grid_view_rounded),
            simplePage('MY COLLECTION', Icons.inventory_2_outlined),
            simplePage('PROFILE', Icons.person_outline),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: panel,
        indicatorColor: ShopHomeState.blue.withOpacity(.2),
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(
            icon: Icon(Icons.grid_view_rounded), label: 'Categories'),
          NavigationDestination(
            icon: Icon(Icons.inventory_2_outlined), label: 'Collection'),
          NavigationDestination(
            icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  Widget home() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Row(
          children: [
            Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [ShopHomeState.blue, ShopHomeState.purple],
                ),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Icon(Icons.bolt, color: Colors.white, size: 30),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('FF ID SHOP',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.3,
                    )),
                  Text('PREMIUM GAMING WORLD',
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 9,
                      letterSpacing: 2,
                    )),
                ],
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_none),
            ),
          ],
        ),
        const SizedBox(height: 28),
        const Text('WELCOME TO THE',
          style: TextStyle(
            color: Colors.white60,
            letterSpacing: 3,
            fontSize: 11,
          )),
        const SizedBox(height: 5),
        const Text('GAMING UNIVERSE',
          style: TextStyle(
            fontSize: 27,
            fontWeight: FontWeight.w900,
          )),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF123B76),
                Color(0xFF342064),
                Color(0xFF111525),
              ],
            ),
            border: Border.all(color: ShopHomeState.blue.withOpacity(.6)),
            boxShadow: [
              BoxShadow(
                color: ShopHomeState.blue.withOpacity(.18),
                blurRadius: 25,
              ),
            ],
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('⚡ NEXT LEVEL GAMING',
                style: TextStyle(
                  color: Color(0xFF83C8FF),
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                  fontSize: 11,
                )),
              SizedBox(height: 18),
              Text('ENTER YOUR\\nGAMING WORLD',
                style: TextStyle(
                  fontSize: 29,
                  height: 1.15,
                  fontWeight: FontWeight.w900,
                )),
              SizedBox(height: 12),
              Text('Discover a premium gaming experience.',
                style: TextStyle(color: Colors.white70)),
              SizedBox(height: 18),
              Row(
                children: [
                  Icon(Icons.local_fire_department,
                    color: Color(0xFF8DCBFF)),
                  SizedBox(width: 7),
                  Text('BUILT FOR GAMERS',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    )),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 30),
        section('EXPLORE', 'GAMING CATEGORIES'),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.65,
          ),
          itemBuilder: (context, i) {
            return Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: panel,
                borderRadius: BorderRadius.circular(17),
                border: Border.all(
                  color: ShopHomeState.blue.withOpacity(.25),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(categories[i][0],
                    style: const TextStyle(fontSize: 27)),
                  const SizedBox(height: 8),
                  Text(categories[i][1],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    )),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 28),
        section('DISCOVER', 'FEATURED'),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: panel,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Row(
            children: [
              Icon(Icons.stars_rounded,
                color: Color(0xFF8D69FF), size: 35),
              SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('GAMING COLLECTIONS',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(height: 5),
                    Text('Explore permitted gaming collectibles.',
                      style: TextStyle(
                        color: Colors.white54, fontSize: 11)),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, size: 15),
            ],
          ),
        ),
        const SizedBox(height: 25),
        const Center(
          child: Text('FF ID SHOP • LEVEL UP YOUR EXPERIENCE',
            style: TextStyle(
              color: Colors.white38,
              fontSize: 9,
              letterSpacing: 1.2,
            )),
        ),
      ],
    );
  }

  Widget section(String small, String large) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(small,
          style: const TextStyle(
            color: ShopHomeState.blue,
            fontSize: 10,
            letterSpacing: 2,
          )),
        const SizedBox(height: 4),
        Text(large,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w900,
          )),
      ],
    );
  }

  Widget simplePage(String title, IconData icon) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 55, color: ShopHomeState.blue),
          const SizedBox(height: 14),
          Text(title,
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 21,
            )),
          const SizedBox(height: 8),
          const Text('Coming in a future upgrade.',
            style: TextStyle(color: Colors.white54)),
        ],
      ),
    );
  }
}

class ShopHomeState {
  static const blue = Color(0xFF168BFF);
  static const purple = Color(0xFF873DFF);
}
