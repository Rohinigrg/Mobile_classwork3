import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const new({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {

  int _selectedIndex=0;

  List<Widget> lstBottomScreen=[
    const Area
  ]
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
            label: 'Home', 
            ),
            BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag), 
            label: 'Cart', 
            ), 
            BottomNavigationBarItem(
            icon: Icon(Icons.person), 
            label: 'Profile', 
            ),
            BottomNavigationBarItem(
            icon: Icon(Icons.person), 
            label: 'About', 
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