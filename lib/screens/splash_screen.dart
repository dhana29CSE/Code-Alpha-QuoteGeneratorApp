import 'package:flutter/material.dart';
import 'package:flutter_application_2/screens/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.white,
              Colors.pinkAccent,
              Colors.pink
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight
            ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.lightbulb,size: 100,color: Colors.amber,shadows: [
                Shadow(color: Colors.black54,
                  offset: Offset(3.0, 3.0),
                  blurRadius: 3.0)
              ],),
              SizedBox(height: 5,),
              Text("Wise Words",style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
                shadows: [Shadow(
                  color: Colors.black54,
                  offset: Offset(3.0, 3.0),
                  blurRadius: 3.0
                )]
                ),
              ),
              SizedBox(height: 8,),
              Text("Stay Motivated with Wise Words",style: TextStyle(color: Colors.white,fontSize: 15),),
              SizedBox(height: 100,),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  elevation: 10,
                ),
                onPressed: (){
                setState(() {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen()));
                });
              }, child: Text("Get Started",style: TextStyle(color: Colors.pink,fontWeight: FontWeight.bold),))
            ],
          ),
        ),
      ),
    );
  }
}