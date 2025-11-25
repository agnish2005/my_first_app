import 'package:flutter/material.dart';
import 'package:my_first_app/login.dart';
import 'package:my_first_app/main.dart';

class SignupPage extends StatefulWidget {
  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  bool _isObscure = true;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(

      body:SingleChildScrollView(
        child: Container(
          constraints: BoxConstraints(minHeight: size.height),
          width: double.infinity,
          child: Stack(
            alignment: Alignment.center,
            children: <Widget>[
              Positioned(
                  top: 0,
                  right: 0,
                  child: Image.asset(
                    'assets/Image/circle1.png',width: size.width*0.6,
                  )),
              Positioned(
                  bottom: 0,
                  left: 0,
                  child: Image.asset(
                    'assets/Image/rectangle.png',width: size.width*0.4,
                  )),
              Positioned(
                bottom: 20,
                left: 0,
                right: 0,
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "If you have Account?",
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(width: 5,),
                      GestureDetector(
                        onTap: (){
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => LoginPage()
                              ));
                        },
                        child: Text(
                          "Login",style: TextStyle(fontWeight: FontWeight.w600,fontSize: 14,fontFamily: 'Poppins',color: Color(0xFF000000)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Join here',style: TextStyle(fontFamily: 'Poppins',fontSize: 25,fontWeight: FontWeight.w600,color: Color(0xFF02AEA8)),),
                      SizedBox(height: 5,),
                      Text('Welcome back you’ve been missed!',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 17,fontFamily: 'Poppins'),),
                      SizedBox(height: 50,),
                      Padding(
                        padding: const EdgeInsets.all(25),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Padding(
                                    padding: EdgeInsets.all(1),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(left: 4),
                                          child: Text('First Name'),
                                        ),
                                        SizedBox(height: 10,),
                                        TextField(
                                          decoration: InputDecoration(
                                            hintText: 'First Name',
                                            hintStyle: TextStyle(color: Color(0xFF000000).withOpacity(0.40),fontSize: 15,fontWeight: FontWeight.w400),
                                            filled: true,
                                            fillColor: Color(0xFFD2EEED).withOpacity(0.44),
                                            border: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(20),
                                              borderSide: BorderSide.none,
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(20),
                                              borderSide: BorderSide(color: Color(0xFF017E7A)), // Set the border color when the field is focused
                                            ),
                                            prefixIcon: Icon(Icons.person, color: Color(0xFF017E7A).withOpacity(0.8)),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(width: 5,),
                                Expanded(
                                  child: Padding(
                                    padding: EdgeInsets.all(1),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(left: 4),
                                          child: Text('Last Name'),
                                        ),
                                        SizedBox(height: 10,),
                                        TextField(
                                          decoration: InputDecoration(

                                            hintText: 'Last Name',
                                            hintStyle: TextStyle(color: Color(0xFF000000).withOpacity(0.40),fontSize: 15,fontWeight: FontWeight.w400),
                                            filled: true,
                                            fillColor: Color(0xFFD2EEED).withOpacity(0.44),
                                            border: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(20),
                                              borderSide: BorderSide.none,
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(20),
                                              borderSide: BorderSide(color: Color(0xFF017E7A)), // Set the border color when the field is focused
                                            ),
                                            prefixIcon: Icon(Icons.person, color: Color(0xFF017E7A).withOpacity(0.8)),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 15,),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Email Address')
                              ],
                            ),
                            SizedBox(height: 10,),
                            TextField(
                              decoration: InputDecoration(
                                hintText: 'Your Email',
                                hintStyle: TextStyle(color: Color(0xFF000000).withOpacity(0.40),fontSize: 15,fontWeight: FontWeight.w400),
                                filled: true,
                                fillColor: Color(0xFFD2EEED).withOpacity(0.44),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: BorderSide.none,
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: BorderSide(color: Color(0xFF017E7A)), // Set the border color when the field is focused
                                ),
                                prefixIcon: Icon(Icons.email, color: Color(0xFF017E7A).withOpacity(0.8)),
                              ),
                            ),
                            SizedBox(height: 20,),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Phone')
                              ],
                            ),
                            SizedBox(height: 10,),
                            TextField(
                              decoration: InputDecoration(
                                hintText: 'Your Phone',
                                hintStyle: TextStyle(color: Color(0xFF000000).withOpacity(0.40),fontSize: 15,fontWeight: FontWeight.w400),
                                filled: true,
                                fillColor: Color(0xFFD2EEED).withOpacity(0.44),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: BorderSide.none,
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: BorderSide(color: Color(0xFF017E7A)), // Set the border color when the field is focused
                                ),
                                prefixIcon: Icon(Icons.phone, color: Color(0xFF017E7A).withOpacity(0.8)),
                              ),
                            ),
                            SizedBox(height: 20,),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Password')
                              ],
                            ),
                            SizedBox(height: 10,),
                            TextField(
                              decoration: InputDecoration(
                                hintText: 'Your Password',
                                hintStyle: TextStyle(color: Color(0xFF000000).withOpacity(0.40), fontSize: 15, fontWeight: FontWeight.w400),
                                filled: true,
                                fillColor: Color(0xFFD2EEED).withOpacity(0.44),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: BorderSide.none,
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: BorderSide(color: Color(0xFF017E7A)), // Set the border color when the field is focused
                                ),
                                prefixIcon: Icon(Icons.lock, color: Color(0xFF017E7A).withOpacity(0.8)),
                                suffixIcon: IconButton(
                                  icon: Icon(_isObscure ? Icons.visibility_off : Icons.visibility), // Toggle icon based on password visibility
                                  onPressed: () {
                                    setState(() {
                                      _isObscure = !_isObscure; // Toggle password visibility
                                    });
                                  },
                                  color: Color(0xFF017E7A).withOpacity(0.8),
                                ),
                              ),
                              obscureText: _isObscure, // Hide or unhide password based on state
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            SizedBox(height: 20,),
                            Center(
                              child: SizedBox(
                                width: MediaQuery.of(context).size.width * 0.9,
                                height: 45,
                                child: OutlinedButton(
                                  onPressed: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => MyHomePage(title: 'Flutter container')
                                        ));
                                  },
                                  style: OutlinedButton.styleFrom(
                                    backgroundColor: Color(0xFF7DF3EF),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    side: BorderSide.none,
                                  ),
                                  child: Text('Sign Up',style: TextStyle(color: Colors.black),),
                                ),
                              ),
                            ),

                          ],
                        ),
                      )
                    ],
                  )
              )
            ],
          ),
        ),
      )
    );
  }
}