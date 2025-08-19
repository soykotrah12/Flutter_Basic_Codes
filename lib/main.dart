import 'package:flutter/material.dart';

main(){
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

  MySnackBar(message,context){
    return ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message))
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.purpleAccent,
          title: Text('Beach Ltd..'),
          actions: [
            IconButton(onPressed: (){MySnackBar('You press on comments',context);}, icon: Icon(Icons.comment)),
            IconButton(onPressed: (){MySnackBar('You press on Message',context);}, icon: Icon(Icons.mail)),
            IconButton(onPressed: (){MySnackBar('You press on Accounts',context);}, icon: Icon(Icons.person)),
          ],

        ),
        body: Container(
          padding: EdgeInsets.only(top: 30),
          height: 500,
          width: 500 ,
          child: Image.asset('assets/images/Sd1.jpg'),
        ),



        floatingActionButton: FloatingActionButton(
           elevation: 5,
            child: Icon(Icons.add),
            onPressed: (){
              MySnackBar('You press on Add something',context);
            },),
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.purpleAccent,
          selectedItemColor: Colors.limeAccent,

          elevation: 20,
          currentIndex: 0,

          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home),label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.comment),label: 'Contact'),
            BottomNavigationBarItem(icon: Icon(Icons.person),label: 'Profile'),
          ],
          onTap: (int index){
            if(index==0){
              MySnackBar('This is Home page', context);
            }
            if(index==1){
              MySnackBar('This is Contact page', context);
            }
            if(index==2){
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
                      )
                  )
              ),
              ListTile(leading:Icon(Icons.home), title:Text('Home'),),
              ListTile(leading:Icon(Icons.contact_mail),title: Text('Contact'),),
              ListTile(leading: Icon(Icons.person),title: Text('Profile'),),
            ],
          ),
        ),


        

    )
    );
  }
}
