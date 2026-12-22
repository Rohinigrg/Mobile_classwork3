import 'package:classwork3/pages/areaofcircle_page.dart';
import 'package:classwork3/pages/arithemetic_page.dart';
import 'package:classwork3/pages/simpleInterest_page.dart';
import 'package:classwork3/pages/student_details_page.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const new({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {

  int _selectedIndex=0;

  List<Widget> lstBottomScreen=[
    const ArithemeticPage(),
    const AreaofcirclePage(),
    const SimpleinterestPage(),
    const StudentDetailsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
        centerTitle: true,
      ),
      body: lstBottomScreen[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home), 
            label: 'Arithemetic', 
            ),
            BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag), 
            label: 'AreaofCircle', 
            ), 
            BottomNavigationBarItem(
            icon: Icon(Icons.person), 
            label: 'SI', 
            ),
            BottomNavigationBarItem(
            icon: Icon(Icons.person), 
            label: 'StudentDetails', 
            ),   

        ],
        backgroundColor: Colors.amber,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.black,
        currentIndex: _selectedIndex,
        onTap: (index){
          setState(() {
            _selectedIndex=index;
          });
        },
        ),
    );
  }
}