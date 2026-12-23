 import 'package:classwork3/bottom_page/area_of_circle_page.dart';
import 'package:classwork3/bottom_page/arthimetic_page.dart';
import 'package:classwork3/bottom_page/simple_interest_page.dart';
import 'package:classwork3/bottom_page/student_details_page.dart';
import 'package:material_ui/material_ui.dart';


class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int? _selectedIndex;

  final List<Widget> lstBottomScreen = [
    const AreaOfCirclePage(),
    const ArithmeticPage(),
    const SimpleInterestPage(),
    const StudentDetailsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        centerTitle: true,
        actions: [
          if (_selectedIndex != null)
            IconButton(
              icon: const Icon(Icons.clear),
              tooltip: 'Clear',
              onPressed: () {
                setState(() {
                  _selectedIndex = null;
                });
              },
            ),
        ],
      ),
      body: _selectedIndex == null
          ? const SizedBox.shrink()
          : lstBottomScreen[_selectedIndex!],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.circle_outlined),
            label: 'AOC',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Arthmetic',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.percent),
            label: 'S.I',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: 'Stud details',
          ),
        ],
        backgroundColor: Colors.lightBlue,
        selectedItemColor: _selectedIndex == null ? Colors.black : Colors.white,
        unselectedItemColor: Colors.black,
        currentIndex: _selectedIndex ?? 0,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}