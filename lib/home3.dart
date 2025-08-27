import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final PageController _pageController = PageController();
  int pageIndex = 0;
  List<Widget> pages = [
    Container(color: Colors.red[100]),
    Container(color: Colors.deepPurple[100]),
    Container(color: Colors.green[100]),
    Container(color: Colors.blue[100]),
    Container(color: Colors.pink[100]),
    Container(color: Colors.amber[100]),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        itemCount: pages.length,
        itemBuilder: (context, index) => pages[index],
        controller: _pageController,
        onPageChanged: (value) {
          pageIndex = value;
        },
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          FloatingActionButton(
            onPressed: () {
              if (pageIndex == 0) {
                _pageController.animateToPage(
                  pages.indexOf(pages.last),
                  duration: Duration(seconds: 1),
                  curve: Curves.easeIn,
                );
              } else {
                _pageController.animateToPage(
                  --pageIndex,
                  duration: Duration(seconds: 1),
                  curve: Curves.easeIn,
                );
              }
            },
            child: Icon(Icons.arrow_back),
          ),
          FloatingActionButton(
            onPressed: () {
              if (pageIndex ==  pages.indexOf(pages.last)) {
                _pageController.animateToPage(
                  pages.indexOf(pages.first),
                  duration: Duration(seconds: 1),
                  curve: Curves.easeIn,
                );
              } else {
                _pageController.animateToPage(
                  ++pageIndex,
                  duration: Duration(seconds: 1),
                  curve: Curves.easeIn,
                );
              }
            },
            child: Icon(Icons.arrow_forward),
          ),
        ],
      ),
    );
  }
}
