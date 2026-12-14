import 'package:material_ui/material_ui.dart';

class BotNavigationScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<BotNavigationScreen> createState() => _BotNavigationScreenState();
}

class _BotNavigationScreenState extends State<BotNavigationScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    _PlaceholderPage(title: 'Home'),
    _PlaceholderPage(title: 'Calendar'),
    _PlaceholderPage(title: 'Activity'),
    _PlaceholderPage(title: 'Settings'),
  ];

  void _addReminder() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Add reminder tapped'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),

      // floatingActionButton: FloatingActionButton(
      //   onPressed: _addReminder,
      //   tooltip: 'Add reminder',
      //   child: const Icon(Icons.add),
      // ),
      // floatingActionButtonLocation: .centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        color: Theme.of(context).colorScheme.surface,

        child: SizedBox(
          height: 64,
          child: Row(
            children: [
              _navigationDestination(
                label: 'Home',
                icon: Icons.home_outlined,
                selectedIcon: Icons.home,
                index: 0,
              ),
              _navigationDestination(
                label: 'Calendar',
                icon: Icons.calendar_month_outlined,
                selectedIcon: Icons.calendar_month,
                index: 1,
              ),

              SizedBox(
                width: 48,
                height: 48,
                child: Center(
                  child: FloatingActionButton.small(
                    onPressed: _addReminder,
                    tooltip: 'Add reminder',
                    child: const Icon(Icons.add),
                  ),
                ),
              ),

              _navigationDestination(
                label: 'Activity',
                icon: Icons.bar_chart_outlined,
                selectedIcon: Icons.bar_chart,
                index: 0,
              ),
              _navigationDestination(
                label: 'Home',
                icon: Icons.settings_outlined,
                selectedIcon: Icons.settings,
                index: 0,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navigationDestination({
    required String label,
    required IconData icon,
    required IconData selectedIcon,
    required int index,
  }) {
    final bool isSelected = _selectedIndex == index;
    final Color destinationColor = isSelected
        ? Theme.of(context).colorScheme.primary
        : Theme.of(context).colorScheme.onSurfaceVariant;

    return Expanded(
      child: Semantics(
        button: true,
        selected: isSelected,
        label: label,
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () {
            setState(() {
              _selectedIndex = index;
            });
          },
          child: SizedBox(
            height: 64,
            child: ExcludeSemantics(
              child: Column(
                mainAxisAlignment: .center,
                children: [
                  Icon(
                    isSelected ? selectedIcon : icon,
                    color: destinationColor,
                    size: 22,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: destinationColor,
                      fontSize: 11,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PlaceholderPage extends StatelessWidget {
  const new({
    required this.title,
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        '$title page',
        style: Theme.of(context).textTheme.headlineMedium,
      ),
    );
  }
}
