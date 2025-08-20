import 'package:flutter/material.dart';

class Portfolio extends StatelessWidget {
  const Portfolio({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Container(
            margin: EdgeInsets.only(bottom: 10),
            height: 100,
            width: 100,
            color: Colors.deepOrange,
            child: Center(child: Text("Hello")),
          ),
          Container(
            margin: EdgeInsets.only(bottom: 10),
            height: 100,
            width: 100,
            color: Colors.cyanAccent,
            child: Image.asset("assets/images/mock.jpg"),
          ),
          Container(
            margin: EdgeInsets.only(bottom: 10),
            height: 100,
            width: 100,
            color: Colors.amberAccent,
          ),
          Container(
            margin: EdgeInsets.only(bottom: 10),
            height: 100,
            width: 100,
            color: Colors.cyanAccent,
          ),
          Container(
            margin: EdgeInsets.only(bottom: 10),
            height: 100,
            width: 100,
            color: Colors.cyanAccent,
          ),
          Container(
            margin: EdgeInsets.only(bottom: 10),
            height: 100,
            width: 100,
            color: Colors.black,
          ),
          Container(
            margin: EdgeInsets.only(bottom: 10),
            height: 100,
            width: 100,
            color: Colors.amber,
          ),
        ],
      ),
    );
  }
}
