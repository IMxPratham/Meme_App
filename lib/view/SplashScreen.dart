import 'package:flutter/material.dart';
import 'package:meme_app/view/mainscreen.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class Splashscreen extends StatelessWidget {
  const Splashscreen({super.key});

  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Mainscreen()),
      );
    });
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: screenHeight * 0.45,
                width: screenWidth * 0.9,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(150),
                  image: DecorationImage(
                    image: AssetImage('images/unsadlogo.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(height: 20),
              Text(
                "UnSad App",
                style: TextStyle(
                    fontSize: screenWidth * 0.12, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: screenHeight * 0.02),
              SpinKitWave(
                color: Colors.black,
                size: screenWidth * 0.1,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
