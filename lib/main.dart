import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(),
      showSemanticsDebugger: false,
      debugShowCheckedModeBanner: false,

      home: const ImageExample(),
    );
  }
}

class ImageExample extends StatefulWidget {
  const ImageExample({super.key});

  @override
  State<ImageExample> createState() => _ImageExampleState();
}

class _ImageExampleState extends State<ImageExample> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(18.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                InkWell(
                  onTap: () {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text('Image 1 tapped')));
                  },
                  child: Image.asset(
                    'assets/imge1.jpg',
                    width: 100,
                    height: 100,
                  ),
                ),
                Image.asset('assets/imge1.jpg', width: 100, height: 100),
              ],
            ),
          ),
          InkWell(
            onTap: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Image 2 tapped')));
            },
            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Image.asset('assets/image3.jpg', width: 100, height: 100),
                  Image.asset('assets/image3.jpg', width: 100, height: 100),
                ],
              ),
            ),
          ),
          InkWell(
            onTap: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Image 3 tapped')));
            },
            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Image.asset('assets/image2.jpg', width: 100, height: 100),
                  Image.asset('assets/image2.jpg', width: 100, height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
