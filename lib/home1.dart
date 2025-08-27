import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Image.network(
            'https://images.contentstack.io/v3/assets/bltcedd8dbd5891265b/blt134818d279038650/6668df6434f6fb5cd48aac34/beautiful-flowers-rose.jpeg',
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Center(
                child: CircularProgressIndicator(
                  value: loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                      : null,
                ),
              );
            },
            errorBuilder: (context, error, stackTrace) =>
                Text(error.toString(), style: TextStyle(color: Colors.red)),
            opacity: AlwaysStoppedAnimation(0.3),
            height: 100,
          ),
          // Image(image:  NetworkImage(''),),
          Image.asset('assets/images/img.jpeg'),
          SvgPicture.network(
            'https://raw.githubusercontent.com/dnfield/flutter_svg/7d374d7107561cbd906d7c0ca26fef02cc01e7c8/example/assets/flutter_logo.svg?sanitize=true',
          ),
          SvgPicture.asset('assets/icons/e_commerce.svg'),
          CircleAvatar(
            radius: 40,
            backgroundColor: Colors.blue[100],
            backgroundImage: AssetImage('assets/images/img.jpeg'),child: Text('A'),
          ),
        ],
      ),
    );
  }
}
