import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_auth/pages/home_screen.dart';

class VerificationPendingScreen extends StatefulWidget {
  const VerificationPendingScreen({super.key});

  @override
  State<VerificationPendingScreen> createState() => _VerificationPendingScreenState();
}

class _VerificationPendingScreenState extends State<VerificationPendingScreen> {
  late Timer timer;
  @override
  void initState(){
    timer= Timer.periodic(Duration(seconds: 3),(timer){
      isVerified();

    });
    super.initState();
  }
  void isVerified(){
    User user = FirebaseAuth.instance.currentUser!;
    user.reload();

    if(user.emailVerified){
      timer.cancel();
      Navigator.of(context).push(MaterialPageRoute(builder: (context){
        return HomeScreen();
      }));

    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Verification Pending'),
      ),
      body:Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Please check your email & click on the link'),
          ],
        ),
      ),
    );
  }
}