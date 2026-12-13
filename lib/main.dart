import 'package:ingata/screens/bot_navigation_screen.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const ingata());

class ingata extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const BotNavigationScreen(),
    );
  }
}
