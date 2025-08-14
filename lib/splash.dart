import 'package:flutter/material.dart';
import './loginpage.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    splash(); 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
         Color(0xFF0F2027),
         Color(0xFF1B2E35),
         Color(0xFF203A43),
         Color(0xFF2B4A55),
         Color(0xFF2C5364),
         Color(0xFF2c5364)
            ],
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
          ),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Welcome in!",
              style: TextStyle(color: Colors.white, fontSize: 32,fontWeight:FontWeight.w400),
            ),
          ],
        ),
      ),
    );
  }
  Future splash()async{
    Future.delayed(Duration(seconds:3),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Home()));
    });
  }
}
