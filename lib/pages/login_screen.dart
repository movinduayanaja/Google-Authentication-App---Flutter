import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_auth/pages/home_screen.dart';
import 'package:flutter_auth/pages/registration_screen.dart';
import 'package:flutter_auth/widgets/custom_button.dart';
import 'package:flutter_auth/widgets/custom_text_form_field.dart';
import 'package:fluttertoast/fluttertoast.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  bool isLoading = false;

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  Future<void> login() async {
    try{
      setState(() {
        isLoading =true;
      });
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text, 
        password: passwordController.text
        );

        Navigator.push(
          context, 
          MaterialPageRoute(
            builder: (context) => HomeScreen(),
        ),);

    }on FirebaseAuthException catch (e){
      if(e.code == "invalid-credential"){
        Fluttertoast.showToast(
        msg: e.toString(),
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0
      );

      }
    } catch(e){
      Fluttertoast.showToast(
        msg: e.toString(),
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0
      );
    } finally{
      setState(() {
        isLoading =false;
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
                  "Login",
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
                  height: size.height *0.02,
                ),
                  isLoading
                    ? CircularProgressIndicator(color: Colors.black,) 
                    :CustomButton(
                     text:'Login',
                     onPress: () {
                      if(_formKey.currentState!.validate()){
                        _formKey.currentState!.save();
                        login();
                      }
                    },
                    ),
                    SizedBox(
                      height: size.height *0.04,
                ),
                Center(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(builder: (context){
                        return RegistrationScreen();

                      }));
                    },
                    child: Text(
                      "Register now",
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