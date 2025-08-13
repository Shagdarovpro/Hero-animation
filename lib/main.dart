import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: '/details',
          builder: (context, state) {
            final item = state.extra as Map<String, String>;
            return DetailScreen(item: item);
          },
        ),
      ],
    );

    return MaterialApp.router(
      title: 'Hero Animation Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      routerConfig: router,
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, String>> items = const [
    {
      'title': 'Mountains',
      'image': 'https://picsum.photos/id/1018/600/400',
      'description': 'Beautiful mountain landscape.'
    },
    {
      'title': 'Beach',
      'image': 'https://picsum.photos/id/1015/600/400',
      'description': 'Sunny beach with palm trees.'
    },
    {
      'title': 'City',
      'image': 'https://picsum.photos/id/1025/600/400',
      'description': 'Modern city skyline at sunset.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hero Animation Demo')),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return GestureDetector(
            onTap: () {
              context.push('/details', extra: item);
            },
            child: Card(
              clipBehavior: Clip.hardEdge,
              margin: const EdgeInsets.symmetric(vertical: 10),
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Hero(
                    tag: item['title']!,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                      child: Image.network(item['image']!, fit: BoxFit.cover),
                    ),
                  ),
                  ListTile(
                    title: Text(item['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class DetailScreen extends StatefulWidget {
  final Map<String, String> item;
  const DetailScreen({super.key, required this.item});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeIn;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    _fadeIn = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    return Scaffold(
      appBar: AppBar(title: Text(item['title']!)),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Hero(
            tag: item['title']!,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(16)),
              child: Image.network(item['image']!, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 20),
          FadeTransition(
            opacity: _fadeIn,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                item['description']!,
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ),
          const Spacer(),
          FadeTransition(
            opacity: _fadeIn,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {},
                icon: const Icon(Icons.favorite_border),
                label: const Text("Like", style: TextStyle(fontSize: 18)),
              ),
            ),
          )
        ],
      ),
    );
  }
}
