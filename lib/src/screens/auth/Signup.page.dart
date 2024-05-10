import 'package:flutter/material.dart';

import '../../models/UserModel.dart';
import '../../services/AuthService.dart';
import '../../shared/loading.dart';
import '../../utils/Form.validator.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/auth_form_fields.dart';
import '../bottomNavBar/BottomNavBar.dart';

class SignupScreen extends StatefulWidget {
  @override
  _SignupScreenState createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _contactController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _contactController.dispose();
    super.dispose();
  }

  bool _isLoading = false;

  void _signUp() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      String email = _emailController.text;
      String password = _passwordController.text;
      String contact = _contactController.text;

      UserModel? user = await FirebaseAuthService().signUpWithEmailAndPassword(email, password, contact);

      if (user != null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => BottomNavScreen(userEmail: user.email, uid: user.uid,),
          ),
        );
      } else {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text('Error'),
              content: Text('Failed to sign up. Please try again.'),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text('OK'),
                ),
              ],
            );
          },
        );
      }

      setState(() {
        _isLoading = false;
      });

      
    // Null check before calling reset
    if (_formKey.currentState != null) {
      _formKey.currentState!.reset();
    }
    }
  }

  @override
  Widget build(BuildContext context) {
    return _isLoading
        ? Loading()
        : Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: MediaQuery.of(context).size.height * 0.45,
                width: MediaQuery.of(context).size.width,
                child: Image.asset(
                  "assets/images/logimage.png",
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.08),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      Text(
                        "Sign up",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                        ),
                      ),
                      SizedBox(height: 20,),
                      CustomTextField(
                        controller: _emailController,
                        labelText: 'Email',
                        validator: FormValidator.validateEmail,
                        leading: Icon(Icons.email),
                      ),
                      SizedBox(height: 16.0),
                      CustomTextField(
                        controller: _contactController,
                        labelText: 'Contact',
                        validator: FormValidator.validateContact,
                        leading: Icon(Icons.phone),
                      ),
                      SizedBox(height: 16.0),
                      CustomTextField(
                        controller: _passwordController,
                        labelText: 'Password',
                        validator: FormValidator.validatePassword,
                        obscureText: true,
                        leading: Icon(Icons.lock_outlined),
                      ),
                      SizedBox(height: 24.0),
                      CustomButton(
                        text: 'Sign Up',
                        onPressed: _signUp,
                      ),
                      SizedBox(height: 20,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "Already have an account? ",
                            style: TextStyle(
                              fontSize: 16,
                            ),
                          ),
                          GestureDetector(
                            onTap: (){
                              Navigator.pushReplacementNamed(context, '/login');
                            },
                            child: Text(
                              "Sign In",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.blue,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
