import 'package:material_ui/material_ui.dart';

import 'arithmetic_page.dart';
import 'circle_area_page.dart';
import 'simple_interest_page.dart';
import 'student_details_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int? _selectedIndex;

  static const _tools = <_DashboardTool>[
    _DashboardTool(
      title: 'Area of a circle',
      description: 'Calculate an area using the radius',
      icon: Icons.circle_outlined,
    ),
    _DashboardTool(
      title: 'Arithmetic operations',
      description: 'Add, subtract, multiply, or divide',
      icon: Icons.calculate_outlined,
    ),
    _DashboardTool(
      title: 'Simple interest',
      description: 'Calculate interest on a principal amount',
      icon: Icons.savings_outlined,
    ),
    _DashboardTool(
      title: 'Student details',
      description: 'View and manage student records',
      icon: Icons.school_outlined,
    ),
  ];

  void _showDashboard() {
    setState(() => _selectedIndex = null);
  }

  Widget _buildPage(int index) {
    return switch (index) {
      0 => CircleAreaPage(onBack: _showDashboard),
      1 => ArithmeticPage(onBack: _showDashboard),
      2 => SimpleInterestPage(onBack: _showDashboard),
      3 => StudentDetailsPage(onBack: _showDashboard),
      _ => throw RangeError.index(index, _tools),
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _selectedIndex == null
          ? AppBar(
              title: const Text('Dashboard'),
              backgroundColor: Colors.blue,
              centerTitle: true,
            )
          : null,
      body: _selectedIndex == null
          ? ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const SizedBox(height: 20),
                for (var index = 0; index < _tools.length; index++)
                  Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      leading: CircleAvatar(
                        backgroundColor: Theme.of(context)
                            .colorScheme
                            .secondaryContainer,
                        child: Icon(_tools[index].icon),
                      ),
                      title: Text(
                        _tools[index].title,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(_tools[index].description),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () => setState(() => _selectedIndex = index),
                    ),
                  ),
              ],
            )
          : IndexedStack(
              index: _selectedIndex,
              children: List.generate(_tools.length, _buildPage),
            ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex ?? 0,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.circle_outlined),
            label: 'Circle',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate_outlined),
            label: 'Arithmetic',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.savings_outlined),
            label: 'Interest',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school_outlined),
            label: 'Students',
          ),
        ],
      ),
    );
  }
}

class _DashboardTool {
  const _DashboardTool({
    required this.title,
    required this.description,
    required this.icon,
  });

  final String title;
  final String description;
  final IconData icon;
}
