import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_auth/pages/login_screen.dart';
import 'package:flutter_auth/pages/verification_pending_screen.dart';
import 'package:flutter_auth/widgets/custom_button.dart';
import 'package:flutter_auth/widgets/custom_text_form_field.dart';
import 'package:fluttertoast/fluttertoast.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreen();
}

class _RegistrationScreen extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  bool isLoading = false;
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  Future<void> signUp() async {
    try{
      setState(() {
        isLoading = true;
      });
      UserCredential userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text
       );

       if(!userCredential.user!.emailVerified){
        userCredential.user!.sendEmailVerification();

       }
       Fluttertoast.showToast(
        msg: "Email successfully sent",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.greenAccent,
        textColor: Colors.white,
        fontSize: 16.0
    );
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => VerificationPendingScreen(),
      ),
      
      );

    }catch(e){
      Fluttertoast.showToast(
        msg: e.toString(),
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0
      );
      print(e);
    }finally {
      setState(() {
        isLoading = false;
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: size.height *0.1,
                ),
                Text(
                  "Register",
                  style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                  ),
                  ),
                  Text(
                  "Welcome Back to the app",
                  style: TextStyle(
                    fontSize: 14,
                    
                  ),
                  ),
                  SizedBox(
                  height: size.height *0.1,
                ),
                CustomTextFormField(
                  title: 'Name', 
                  controller: nameController,
                  validator: (p0) {
                    if (p0!.isEmpty){
                      return 'Please enter your name';
            
                    }
                    return null;
                  },
                  ),
                  SizedBox(
                  height: size.height *0.04,
                ),
                CustomTextFormField(
                  title: 'Email', 
                  controller: emailController,
                  validator: (p0) {
                    if (p0!.isEmpty){
                      return 'Please enter your email';
            
                    }
                    return null;
                  },
                  ),
                  SizedBox(
                  height: size.height *0.04,
                ),
                  CustomTextFormField(
                  title: 'Password', 
                  controller: passwordController,
                  validator: (p0) {
                    if (p0!.isEmpty){
                      return 'Please enter your password';
            
                    }
                    return null;
                  },
                  obscureText: true,
                  ),
                  SizedBox(
                  height: size.height *0.04,
                ),
                isLoading
                  ?CircularProgressIndicator(color: Colors.black,)
                  :CustomButton(
                    text:'Register Now',
                    onPress: () {
                      if(_formKey.currentState!.validate()){
                        _formKey.currentState!.save();
                        signUp();
                      }
                    },
                    ),
                    SizedBox(
                  height: size.height *0.02,
                ),
                    Center(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(builder: (context){
                        return LoginScreen();

                      }));
                    },
                    child: Text(
                      "Login now",
                      style: TextStyle(color: Colors.grey),
                    
                    ),
                  ),
                ),
            
              ],
            ),
          ),
        ),
      ),
    );
  }
}