import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  final appTitle = 'Flutter Drawer Demo';
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: appTitle,
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [HomePage(), CoursesPage(), ProfilePage()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],

      floatingActionButton: FloatingActionButton(
        foregroundColor: Colors.white,
        backgroundColor: const Color.fromARGB(255, 66, 60, 60),
        child: Icon(Icons.add, color: const Color.fromARGB(255, 255, 233, 233)),
        onPressed: () {},
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        backgroundColor: const Color.fromARGB(255, 66, 60, 60),
        unselectedItemColor: Colors.grey,
        selectedItemColor: const Color.fromARGB(255, 253, 253, 253),
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, color: Colors.white),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book, color: Colors.white),
            label: "Courses",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings, color: Colors.white),
            label: "Settings",
          ),
        ],
      ),

      appBar: AppBar(
        //the name of icon is :: more_vert
        actions: [Icon(Icons.more_vert)],
        title: Text(
          "This is My App",
          style: TextStyle(fontSize: 30.0, color: Colors.white),
        ),
        foregroundColor: const Color.fromARGB(255, 245, 240, 255),
        backgroundColor: const Color.fromARGB(255, 66, 60, 60),
      ),

      drawer: Drawer(
        backgroundColor: const Color.fromARGB(255, 193, 216, 213),
        child: ListView(
          padding: const EdgeInsets.all(0),
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 206, 214, 206),
              ),
              child: UserAccountsDrawerHeader(
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 51, 47, 47),
                ),
                accountEmail: Text(
                  "amb90732@gmail.com",
                  style: TextStyle(fontSize: 10.0, color: Colors.white),
                ),
                accountName: Text(
                  'Abdo Ahmed',
                  style: TextStyle(fontSize: 10.0, color: Colors.white),
                ),
                currentAccountPictureSize: Size.square(50),
                currentAccountPicture: CircleAvatar(
                  backgroundColor: Colors.red,
                  child: Text(
                    'A',
                    style: TextStyle(fontSize: 30.0, color: Colors.white),
                  ),
                ),
              ),
            ),

            ListTile(
              leading: Icon(Icons.person, color: Colors.grey),
              title: Text(
                'Profile',
                style: TextStyle(fontSize: 20.0, color: Colors.black),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            //The courses ListTile
            ListTile(
              leading: Icon(Icons.book, color: Colors.grey),
              title: Text(
                'Courses',
                style: TextStyle(fontSize: 20.0, color: Colors.black),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            //The setting ListTile
            ListTile(
              leading: Icon(Icons.settings, color: Colors.grey),
              title: Text(
                'Settings',
                style: TextStyle(fontSize: 20.0, color: Colors.black),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            //the part of logout
            ListTile(
              leading: Icon(Icons.logout_outlined, color: Colors.red),
              title: Text(
                'Log out',
                style: TextStyle(fontSize: 20.0, color: Colors.red),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

//This is the Home Page

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 232, 218, 218),
      body: Column(
        children: [
          SizedBox(
            height: 120,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.all(10),
              children: [
                Image.network(
                  "https://static.vecteezy.com/system/resources/thumbnails/007/343/251/small/school-building-in-flat-style-modern-school-college-building-illustration-vector.jpg",
                ),
                SizedBox(width: 10),
                Image.network(
                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcREa9m2AyQkykgMvNO-pRU_QxxtNespBzlx3w&s",
                ),
                SizedBox(width: 10),
                Image.network(
                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRSmatSr3THeYjp_SWNMu8UFfMQFQURGi87UQ&s",
                ),
              ],
            ),
          ),
          Title(
            color: Colors.white,
            child: Text(
              "Hello, Student",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 30,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 10),

          Title(
            color: Colors.blueGrey,
            child: Text(
              'Welcome to your Dashboard',
              style: TextStyle(fontSize: 20),
            ),
          ),

          Padding(
            padding: EdgeInsetsGeometry.all(12),
            child: Divider(color: Colors.black, thickness: 2),
          ),

          //this is the start of cards
          Center(
            child: Column(
              spacing: 1,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(padding: EdgeInsetsGeometry.all(0)),
                //The first Row
                Row(
                  children: [
                    //the first SizedBox (the left upper)
                    SizedBox(
                      width: 130,
                      height: 65,
                      child: Card(
                        color: const Color.fromARGB(255, 155, 175, 203),
                        child: Column(
                          children: const <Widget>[
                            Icon(
                              Icons.calculate_outlined,
                              color: Colors.black,
                              size: 35,
                            ),
                            Text(
                              'Math',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 50),
                    //the second Sized Box (the right upper)
                    SizedBox(
                      width: 130,
                      height: 65,
                      child: Card(
                        color: const Color.fromARGB(210, 114, 185, 119),
                        child: Column(
                          children: const <Widget>[
                            Icon(
                              Icons.science_outlined,
                              color: Colors.black,
                              size: 35,
                            ),
                            Text(
                              'Science',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 5),

                //the Second Row
                Row(
                  children: [
                    //the left lower
                    SizedBox(
                      width: 130,
                      height: 65,
                      child: Card(
                        color: const Color.fromARGB(255, 209, 106, 106),
                        child: Column(
                          children: const <Widget>[
                            Icon(
                              Icons.code_outlined,
                              color: Colors.black,
                              size: 35,
                            ),
                            Text(
                              'Programming',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 50),

                    //the right lower
                    SizedBox(
                      width: 130,
                      height: 65,
                      child: Card(
                        color: const Color.fromARGB(255, 227, 129, 87),
                        child: Column(
                          children: const <Widget>[
                            Icon(
                              Icons.book_outlined,
                              color: Colors.black,
                              size: 35,
                            ),
                            Text(
                              'English',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ],
            ),
          ),

          //the part of Divider
          Padding(
            padding: EdgeInsetsGeometry.all(10),
            child: Divider(thickness: 2, color: Colors.black),
          ),
          TodoList(),
        ],
      ),
    );
  }
}

class TodoList extends StatefulWidget {
  const TodoList({super.key});

  @override
  State<TodoList> createState() => _TodoListState();
}

class _TodoListState extends State<TodoList> {
  bool task1 = false;
  bool task2 = true;
  bool task3 = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CheckboxListTile(
          value: task1,
          title: Text("Study Math"),
          onChanged: (value) {
            setState(() {
              task1 = value!;
            });
          },
        ),

        CheckboxListTile(
          value: task2,
          title: Text("Flutter Practice"),
          onChanged: (value) {
            setState(() {
              task2 = value!;
            });
          },
        ),
        CheckboxListTile(
          value: task3,
          title: Text("Read English Lesson"),
          onChanged: (value) {
            setState(() {
              task3 = value!;
            });
          },
        ),
      ],
    );
  }
}

//the second page
class CoursesPage extends StatefulWidget {
  const CoursesPage({super.key});

  @override
  State<CoursesPage> createState() => _CoursesPageState();
}

class _CoursesPageState extends State<CoursesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 232, 218, 218),
      body: Center(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 120,
                  height: 110,
                  child: Card(
                    color: Colors.redAccent,
                    child: Column(
                      children: const <Widget>[
                        Icon(
                          Icons.calculate_outlined,
                          color: Colors.white,
                          size: 70,
                        ),
                        Text(
                          "Math",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 40),
                SizedBox(
                  width: 120,
                  height: 110,
                  child: Card(
                    color: Colors.green,
                    child: Column(
                      children: const <Widget>[
                        Icon(
                          Icons.science_outlined,
                          color: Colors.white,
                          size: 70,
                        ),
                        Text(
                          "Sience",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            //This is the second Row......
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 120,
                  height: 110,
                  child: Card(
                    color: Colors.deepPurple,
                    child: Column(
                      children: const <Widget>[
                        Icon(Icons.book_sharp, color: Colors.white, size: 70),
                        Text(
                          "English",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 40),
                SizedBox(
                  width: 120,
                  height: 110,
                  child: Card(
                    color: Colors.lightBlue,
                    child: Column(
                      children: const <Widget>[
                        Icon(
                          Icons.code_off_outlined,
                          color: Colors.white,
                          size: 70,
                        ),
                        Text(
                          "Programming",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            //This is the third Row.....
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 120,
                  height: 110,
                  child: Card(
                    color: Colors.orange,
                    child: Column(
                      children: const <Widget>[
                        Icon(
                          Icons.history_edu_outlined,
                          color: Colors.white,
                          size: 70,
                        ),
                        Text(
                          "History",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 40),
                SizedBox(
                  width: 120,
                  height: 110,
                  child: Card(
                    color: const Color.fromARGB(255, 45, 43, 43),
                    child: Column(
                      children: const <Widget>[
                        Icon(
                          Icons.language_outlined,
                          color: Colors.white,
                          size: 70,
                        ),
                        Text(
                          "Geography",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            //The fourth Row....
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 120,
                  height: 110,
                  child: Card(
                    color: Colors.pinkAccent,
                    child: Column(
                      children: const <Widget>[
                        Icon(
                          Icons.computer_outlined,
                          color: Colors.white,
                          size: 70,
                        ),
                        Text(
                          "IT",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 40),
                SizedBox(
                  width: 120,
                  height: 110,
                  child: Card(
                    color: Colors.blueGrey,
                    child: Column(
                      children: const <Widget>[
                        Icon(Icons.code, color: Colors.white, size: 70),
                        Text(
                          "C#",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

//the third page
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 232, 218, 218),
      body: Column(
        children: [
          SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(
                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR_lDmpy7Pt4ffAvlr3htBdW_Md-E37lnRQy9_NlQEMHflHD7kfYkeMKFnvltGQ6eIJe6k&usqp=CAU",
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Abdo Ahmed",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          SizedBox(height: 4),
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Bmw85956398q3@gmail.com",
                    style: TextStyle(fontSize: 12, color: Colors.black),
                  ),
                ],
              ),

              Padding(
                padding: EdgeInsetsGeometry.all(8),
                child: Divider(thickness: 1, color: Colors.black),
              ),
              Center(
                //The part of SizedBox....
                child: SizedBox(
                  width: 240,
                  height: 30,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Student ID:",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 10),
                      Text("529814", style: TextStyle(color: Colors.red)),
                    ],
                  ),
                ),
              ),
              //the Second SizedBox....
              SizedBox(height: 3),
              SizedBox(
                width: 250,
                height: 30,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Major:',
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 10),
                    Text(
                      "Computer Science",
                      style: TextStyle(color: Colors.red),
                    ),
                  ],
                ),
              ),

              //the part of (Year)....
              Column(
                children: [
                  SizedBox(
                    width: 250,
                    height: 30,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Year:",
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 10),
                        Text(
                          "FreshStudent",
                          style: TextStyle(color: Colors.red),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              //the part of Divider..
              Padding(
                padding: EdgeInsetsGeometry.all(15),
                child: Divider(
                  thickness: 2,
                  color: const Color.fromARGB(255, 115, 112, 104),
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsetsGeometry.all(0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    SizedBox(
                      width: 250,
                      height: 60,
                      child: Card(
                        color: const Color.fromARGB(255, 80, 197, 255),
                        child: Row(
                          children: const <Widget>[
                            Icon(Icons.lock, color: Colors.grey, size: 30),
                            SizedBox(width: 20),
                            Text(
                              "Edit Profile",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    //the second SizedBox....
                    SizedBox(height: 5),
                    SizedBox(
                      width: 250,
                      height: 60,
                      child: Card(
                        color: Colors.amber,
                        child: Row(
                          children: const <Widget>[
                            Icon(
                              Icons.lock_outline_sharp,
                              color: Colors.redAccent,
                              size: 30,
                            ),
                            SizedBox(width: 20),
                            Text(
                              "Change Passward",
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    //The third SizedBox....
                    SizedBox(height: 5),
                    SizedBox(
                      width: 250,
                      height: 60,
                      child: Card(
                        color: const Color.fromARGB(255, 244, 108, 10),
                        child: Row(
                          children: const <Widget>[
                            Icon(
                              Icons.notification_add,
                              color: Colors.green,
                              size: 30,
                            ),

                            SizedBox(width: 40),

                            Text(
                              "Notification",
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          //the part of edit profile and chage password & Notification....
        ],
      ),
    );
  }
}
