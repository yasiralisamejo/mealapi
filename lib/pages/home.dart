import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int myIndex = 0;
  List _screen = [home(), Gallry(), Setting(), Person()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("food"),
        actions: [
          Padding(padding: const EdgeInsets.all(8.0), child: Icon(Icons.home)),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.folder_outlined),
          ),
        ],
      ),

      drawer: Drawer(),
      body: _screen[myIndex],
      bottomNavigationBar: BottomNavigationBar(
        // type: BottomNavigationBarType.fixed,
        currentIndex: myIndex,
        onTap: (index) {
          setState(() {
            myIndex = index;
          });
        },
        selectedIconTheme: IconThemeData(color: Colors.amber),
        selectedItemColor: Colors.blueAccent,
        unselectedIconTheme: IconThemeData(color: Colors.grey),
        unselectedItemColor: Colors.grey,
        unselectedLabelStyle: TextStyle(color: Colors.amber),
        showUnselectedLabels: true,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.photo_album_sharp),
            label: "gallry",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "setting"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Person"),
        ],
      ),
    );
  }
}

class home extends StatelessWidget {
  const home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          "Home ",
          style: TextStyle(
            color: Colors.amber,
            fontFamily: GoogleFonts.aladin().fontFamily,
            fontSize: 30.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class Person extends StatelessWidget {
  const Person({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          "Person",
          style: TextStyle(
            color: Colors.amber,
            fontFamily: GoogleFonts.aladin().fontFamily,
            fontSize: 30.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class Gallry extends StatefulWidget {
  const Gallry({super.key});

  @override
  State<Gallry> createState() => _GallryState();
}

class _GallryState extends State<Gallry> {
  List<String> lst = [
    "https://cdn.pixabay.com/photo/2018/08/29/19/01/fig-3640553_1280.jpg",
    "https://cdn.pixabay.com/photo/2016/11/18/15/40/cookies-1835414_1280.jpg",
    "https://cdn.pixabay.com/photo/2016/03/05/19/02/hamburger-1238246_1280.jpg",
    "https://cdn.pixabay.com/photo/2014/10/23/18/05/burger-500054_1280.jpg",
    "https://cdn.pixabay.com/photo/2023/08/31/15/42/grill-8225405_1280.jpg",
    "https://cdn.pixabay.com/photo/2015/04/08/13/13/food-712665_1280.jpg",
    "https://cdn.pixabay.com/photo/2016/03/05/19/02/lettuce-1238248_1280.jpg",
    "https://cdn.pixabay.com/photo/2016/12/10/21/28/plums-1898196_1280.jpg",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView.count(
        crossAxisCount: 2,
        children: List.generate(lst.length, (index) {
          return Card(
            elevation: 15.0,
            margin: EdgeInsets.all(15.0),
            shadowColor: Colors.amber,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(20.0),
            ),
            child: Column(
              children: [
                Image.network(
                  lst[index],
                  fit: BoxFit.cover,
                  height: 110,
                  width: double.infinity,
                ),
              
                Divider(),
                Text(
                  "Food",
                  style: TextStyle(
                    color: Colors.amber,
                    fontSize: 22.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class Setting extends StatelessWidget {
  const Setting({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          "setting",
          style: TextStyle(
            color: Colors.amber,
            fontFamily: GoogleFonts.aladin().fontFamily,
            fontSize: 30.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
