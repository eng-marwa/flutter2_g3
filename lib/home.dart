import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: Container(
          constraints: BoxConstraints.expand(height: 200),
          margin: EdgeInsets.all(20),
          padding: EdgeInsets.all(20),
          alignment: Alignment.center,
          child: Text('Hello Flutter'),
          decoration: BoxDecoration(
            // color: Colors.red,
            // gradient: LinearGradient(
            //   colors: [Color(0xFF9CECFB), Color(0xFF65C7F7), Color(0xFF0052D4)],
            //   begin: Alignment.topLeft,
            //   end: Alignment.bottomCenter,
            //   stops: [0.0, 0.5, 1.0],
            // ),
            image: DecorationImage(
              image: AssetImage('assets/images/img.jpeg'),
              fit: BoxFit.cover,
              opacity: 1.0,
              colorFilter: ColorFilter.mode(Colors.red, BlendMode.hardLight),
            ),
            // borderRadius: BorderRadius.only(
            //   topRight: Radius.circular(50),
            //   bottomLeft: Radius.circular(50),
            // ),
            border: Border.all(color: Colors.red[900]!, width: 3),
            boxShadow: [
              BoxShadow(
                color: Colors.black,
                spreadRadius: 1,
                blurRadius: 50,
                blurStyle: BlurStyle.solid,
              ),
            ],
            shape: BoxShape.circle
          ),
        ),
      ),
    );
  }
}
