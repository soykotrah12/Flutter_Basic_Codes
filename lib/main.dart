import 'package:first_1/Fragment/About.dart';
import 'package:first_1/Fragment/Calculator.dart';
import 'package:first_1/Fragment/Calendar.dart';
import 'package:first_1/Fragment/Home.dart';
import 'package:first_1/Fragment/Portfolio.dart';
import 'package:flutter/material.dart';

main() {
  runApp(Myapp());
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(primarySwatch: Colors.deepOrange),
      darkTheme: ThemeData(primarySwatch: Colors.grey),
      color: Colors.blue,
      home: HomeActivity(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomeActivity extends StatelessWidget {
  const HomeActivity({super.key});

  MySnackBar(message, context) {
    return ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController( //TabController Add
      length: 5, //মোট কয়টা Tab হবে
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.purpleAccent,
            title: Text('Beach Ltd..'),
            actions: [
              IconButton(
                  onPressed: () {
                    MySnackBar('You press on comments', context);
                  },
                  icon: Icon(Icons.comment)),
              IconButton(
                  onPressed: () {
                    MySnackBar('You press on Message', context);
                  },
                  icon: Icon(Icons.mail)),
              IconButton(
                  onPressed: () {
                    MySnackBar('You press on Accounts', context);
                  },
                  icon: Icon(Icons.person)),
            ],
            bottom: TabBar( // TabBar Add
              //isScrollable: true,
              labelColor: Color(0xFFD0D9EF),
              indicatorColor: Color(0xFFFFFFFF),
              unselectedLabelColor: Color(0xFF151513),


              tabs: [
                Tab(icon: Icon(Icons.home), text: "Home"  ),
                Tab(icon: Icon(Icons.ad_units), text: "Portfolio"),
                Tab(icon: Icon(Icons.calculate_outlined), text: "Calculator"),
                Tab(icon: Icon(Icons.calendar_month), text: "Calendar",),
                Tab(icon: Icon(Icons.person), text: "About",)

              ],
            ),
          ),
          body: TabBarView( //প্রতিটি Tab এ কি দেখাবে
            children: [
              Home(),
              Portfolio(),
              Calculator(),
              Calendar(),
              About()

            ],
          ),
          floatingActionButton: FloatingActionButton(
            elevation: 5,
            child: Icon(Icons.add),
            onPressed: () {
              MySnackBar('You press on Add something', context);
            },
          ),
          bottomNavigationBar: BottomNavigationBar(
            backgroundColor: Colors.purpleAccent,
            selectedItemColor: Colors.limeAccent,
            elevation: 20,
            currentIndex: 0,
            items: [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
              BottomNavigationBarItem(icon: Icon(Icons.comment), label: 'Contact'),
              BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
            ],
            onTap: (int index) {
              if (index == 0) {
                MySnackBar('This is Home page', context);
              }
              if (index == 1) {
                MySnackBar('This is Contact page', context);
              }
              if (index == 2) {
                MySnackBar('This is Profile page', context);
              }
            },
          ),
          drawer: Drawer(
            child: ListView(
              children: [
                Center(
                  child: DrawerHeader(
                    child: UserAccountsDrawerHeader(
                      accountName: Text("Soykot Rahman Rodro"),
                      accountEmail: Text('soykotrahman1212@gmail.com'),
                      currentAccountPicture: Image.asset('assets/images/Soykot.png'),
                    ),
                  ),
                ),
                ListTile(leading: Icon(Icons.home), title: Text('Home')),
                ListTile(leading: Icon(Icons.contact_mail), title: Text('Contact')),
                ListTile(leading: Icon(Icons.person), title: Text('Profile')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
