import 'package:flutter/material.dart';
import '../widgets/game_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final Map<String, List<Map<String, String>>> categories = const {
    'Acción': [
      {'name': 'Fortnite', 'image': 'https://assets.turbologo.com/blog/es/2021/11/18114706/fornite-958x575.png'},
      {'name': 'Call of Duty', 'image': 'https://wallpapers.com/images/hd/call-of-duty-full-hd-yzjae510195b0bvz.jpg'},
    ],
    'Aventura': [
      {'name': 'Minecraft', 'image': 'https://wallpapers.com/images/hd/minecraft-background-cfljc4haleghnajo.jpg'},
      {'name': 'Zelda', 'image': 'https://wallpapers.com/images/hd/princess-zelda-beautiful-as-a-painting-opjbvaf31qbyyp9o.jpg'},
    ],
    'Deportes': [
      {'name': 'FIFA 23', 'image': 'https://cdn2.unrealengine.com/ea-sports-fifa-23-is-coming-to-the-epic-games-store-1920x1080-398e19351a82.jpg'},
      {'name': 'NBA 2K', 'image': 'https://cdn.prgloo.com/media/362f6e7dadd44c77b2257d8f5e8247ed.jpg?width=1200&height=1800'},
    ],
  };

  @override
  Widget build(BuildContext context) {
    final tabs = categories.keys.toList();

    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF1A1A2E),
          title: Row(
            children: [
              // Logo con tamaño controlado
              SizedBox(
                width: 40,
                height: 40,
                child: Image.asset('assets/logo.jpg', fit: BoxFit.cover),
              ),
              const SizedBox(width: 10),
              const Text(
                'Game Zone',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          // 🔹 TabBar mejorada (más intuitiva)
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(50),
            child: Container(
              color: const Color(0xFF16213E),
              child: TabBar(
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: const Color(0xFFE94560), // Color del botón activo
                ),
                labelColor: Colors.white,
                unselectedLabelColor: Colors.grey[400],
                labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                unselectedLabelStyle: const TextStyle(fontSize: 15),
                indicatorPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                tabs: tabs.map((t) {
                  IconData icon;
                  switch (t) {
                    case 'Acción':
                      icon = Icons.sports_esports_rounded;
                      break;
                    case 'Aventura':
                      icon = Icons.explore_rounded;
                      break;
                    case 'Deportes':
                      icon = Icons.sports_soccer_rounded;
                      break;
                    default:
                      icon = Icons.gamepad_rounded;
                  }
                  return Tab(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(icon, size: 20),
                        const SizedBox(width: 6),
                        Text(t),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
        body: TabBarView(
          children: tabs.map((category) {
            final games = categories[category]!;
            return Padding(
              padding: const EdgeInsets.all(12.0),
              child: GridView.builder(
                itemCount: games.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.78,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  final game = games[index];
                  return GameCard(
                    name: game['name']!,
                    imageUrl: game['image']!,
                  );
                },
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
