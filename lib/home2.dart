import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Container(color: Colors.red[100], height: 100),
              Container(color: Colors.blue[100], height: 100),
              SizedBox(
                height: 100,
                child: Row(
                  children: [
                    Expanded(child: Container(color: Colors.green[100])),
                    Expanded(
                      flex: 2,
                      child: Container(color: Colors.grey[200]),
                    ),
                    Expanded(child: Container(color: Colors.yellow[100])),
                    Expanded(
                      flex: 2,
                      child: Container(color: Colors.deepPurple[100]),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 300,
                child: Stack(
                  children: [
                    Container(color: Colors.indigo[100],width: 300,height: 200,),
                    Positioned(top: 100,left: 150,
                      child: Container(
                        color: Colors.deepOrange[100],
                        width: 200,
                        height: 200,
                      ),
                    ),
                    Positioned(left: 10 ,top:150,right: 50,
                      child: Container(height: 100,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.teal[100],
                        ),
                        width: 200,
                      ),
                    ),
                    
                    Positioned(top: 190,left: 155,child: Text('Flutter'))
                  ],
                ),
              ),
              SizedBox(height: 200,child: Wrap(children: [
                Container(width: 100,height: 100,color: Colors.red[100],),
                Container(width: 100,height: 100,color: Colors.green[100],),
                Container(width: 100,height: 100,color: Colors.indigo[100],),
                Container(width: 100,height: 100,color: Colors.blue[100],),
                Container(width: 100,height: 100,color: Colors.pink[100],),
                Container(width: 100,height: 100,color: Colors.yellow[100],),

              ],),)
            ],
          ),
        ),
      ),
    );
  }
}
