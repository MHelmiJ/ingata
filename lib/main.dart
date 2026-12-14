import 'package:ingata/screens/bot_navigation_screen.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const Ingata());

class Ingata extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: .fromSeed(
          seedColor: const Color(0xFF145B55),
          surface: const Color(0xFFF8F6F0),
        ),
      ),
      home: const BotNavigationScreen(),
    );
  }
}
