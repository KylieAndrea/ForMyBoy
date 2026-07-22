import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        appBar: AppBar( 
          backgroundColor: const Color.fromARGB(255, 255, 162, 193),
          title: const Text(
            'For My Boyfriend <3',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color.fromARGB(255, 255, 57, 123), fontFamily: 'serif'),
          ),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              HeartAnimation(),
              SizedBox(height: 30),
              Text(
                'I love you so much mentiroso!',
                style: TextStyle(fontSize: 18, fontFamily: 'serif', color: Color.fromARGB(255, 255, 173, 200)),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: 0,
                child: /*
                Text(
                  'Enter your beautiful name',
                  textAlign: TextAlign.left,
                  style: TextStyle(fontSize: 12, fontFamily: 'serif', color: Color.fromARGB(255, 255, 178, 216)),
                ),
                */ null,
              ),
              SizedBox(
                width: 300,
                child: 
                  Column(
                    children: [
                      TextField(
                        textAlign: TextAlign.center,
                        decoration: InputDecoration(
                          hintText: 'Enter your beautiful name',
                          hintStyle: TextStyle(fontSize: 12, fontFamily: 'serif', color: Color.fromARGB(255, 226, 225, 225)),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(50.0)),
                            borderSide: const BorderSide(
                              color: Color.fromARGB(255, 226, 225, 225),
                              width: 1.5,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(50.0)),
                            borderSide: const BorderSide(
                              color: Color.fromARGB(255, 218, 218, 218),
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
              ),
            ],
          ),
        ),
      )
    );
  }
}

class HeartAnimation extends StatefulWidget {
  const HeartAnimation({super.key});

  @override
  State<HeartAnimation> createState() => _HeartAnimationState();
}

class _HeartAnimationState extends State<HeartAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..repeat(reverse: true);

    _animation = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _animation,
      child: const Icon(
        Icons.favorite,
        color: Color.fromARGB(255, 255, 57, 123),
        size: 80,
      ),
    );
  }
}