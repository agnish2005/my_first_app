import 'package:flutter/material.dart';
import 'package:my_first_app/entry.dart';

class NewPage extends StatefulWidget {
  @override
  _NewPageState createState() => _NewPageState();
}

class _NewPageState extends State<NewPage> {
  bool isAPressed = false;
  bool isBPressed = false;
  bool isCPressed = false;
  bool isDPressed = false;
  bool isEPressed = false;
  bool isTextVisible = false;
  DateTime? selectedTime;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Row(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Image.asset(
                  'assets/Image/back.png',
                  width: 30,
                  height: 30,
                ),
              ),
              Spacer(),
              Text(
                'Entry',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Spacer(),
            ],
          ),
          backgroundColor: Colors.transparent,
          elevation: 0, // No shadow
        ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    height:48,
                    width: MediaQuery.of(context).size.width * 0.43,
                    child: OutlinedButton(onPressed: (){
                      setState(() {
                        isAPressed = true;
                        isBPressed = false;
                      });
                    },
                        style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.resolveWith<Color>(
                                (Set<MaterialState> states) {
                              // Check if the button is pressed
                              if (isAPressed) {
                                return Color(0xFF01BAAC); // Set the background color to black if pressed
                              } else {
                                return Color(0xFFEBF8F7); // Set the default background color
                              }
                            },
                          ),
                          side: MaterialStateProperty.all(BorderSide.none), // Remove the border
                          shape: MaterialStateProperty.all(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        child: Text('Create a new strategy ',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 11,color: Color(0xFF272A30)),)),
                  ),
                  SizedBox(
                    height:48,
                    width: MediaQuery.of(context).size.width * 0.43,
                    child: OutlinedButton(onPressed: (){
                      setState(() {
                        isAPressed = false;
                        isBPressed = true;
                      });
                    },

                        style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.resolveWith<Color>(
                                (Set<MaterialState> states) {
                              // Check if the button is pressed
                              if (isBPressed) {
                                return Color(0xFF01BAAC); // Set the background color to black if pressed
                              } else {
                                return Color(0xFFEBF8F7); // Set the default background color
                              }
                            },
                          ),
                          side: MaterialStateProperty.all(BorderSide.none), // Remove the border
                          shape: MaterialStateProperty.all(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        child: Text('Discover Strategy',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 11,color: Color(0xFF272A30)),)),
                  )
                ],
              ),
              SizedBox(height: 18,),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Position I Would Take',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF010101)),)
                ],
              ),
              SizedBox(height: 18,),
              Row(
                children: [
                  SizedBox(
                    height:48,
                    width: MediaQuery.of(context).size.width * 0.29,
                    child: OutlinedButton(onPressed: (){
                      setState(() {
                        isCPressed = true;
                        isDPressed = false;
                        isEPressed = false;
                      });
                    },
                        style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.resolveWith<Color>(
                                (Set<MaterialState> states) {
                              // Check if the button is pressed
                              if (isCPressed) {
                                return Color(0xFF229D36); // Set the background color to black if pressed
                              } else {
                                return Color(0xFFEBF8F7); // Set the default background color
                              }
                            },
                          ),
                          side: MaterialStateProperty.all(BorderSide.none), // Remove the border
                          shape: MaterialStateProperty.all(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        child: Text('BUY',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 15,color: isCPressed ? Colors.white : Color(0xFF272A30),),)),
                  ),
                  SizedBox(width: 5,),
                  SizedBox(
                    height:48,
                    width: MediaQuery.of(context).size.width * 0.29,
                    child: OutlinedButton(onPressed: (){
                      setState(() {
                        isCPressed = false;
                        isDPressed = true;
                        isEPressed = false;
                      });
                    },

                        style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.resolveWith<Color>(
                                (Set<MaterialState> states) {
                              // Check if the button is pressed
                              if (isDPressed) {
                                return Color(0xFFE73737); // Set the background color to black if pressed
                              } else {
                                return Color(0xFFEBF8F7); // Set the default background color
                              }
                            },
                          ),
                          side: MaterialStateProperty.all(BorderSide.none), // Remove the border
                          shape: MaterialStateProperty.all(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        child: Text('SELL',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 15,color: isDPressed ? Colors.white : Color(0xFF272A30),),)),
                  ),
                  SizedBox(width: 5,),
                  SizedBox(
                    height:48,
                    width: MediaQuery.of(context).size.width * 0.29,
                    child: OutlinedButton(onPressed: (){
                      setState(() {
                        isCPressed = false;
                        isDPressed = false;
                        isEPressed = true;
                      });
                    },

                        style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.resolveWith<Color>(
                                (Set<MaterialState> states) {
                              // Check if the button is pressed
                              if (isEPressed) {
                                return Color(0xFF01BAAC); // Set the background color to black if pressed
                              } else {
                                return Color(0xFFEBF8F7); // Set the default background color
                              }
                            },
                          ),
                          side: MaterialStateProperty.all(BorderSide.none), // Remove the border
                          shape: MaterialStateProperty.all(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        child: Text('BOTH',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 15,color: isEPressed ? Colors.white : Color(0xFF272A30),),)),
                  ),
                ],
              ),
              SizedBox(height: 18,),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Entry Conditions',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF010101)),)
                ],
              ),
              SizedBox(height: 10,),
              Center(
                child: SizedBox(
                  height: 45,
                  width: MediaQuery.of(context).size.width * 0.9, // Set the desired width
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Entry()
                          ));
                    },
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      side: BorderSide(
                        color: Color(0xFFD3D2D2), // Set the color of the border
                        width: 0.8, // Set the width of the border
                      ),
                    ),
                    child: Text(
                      '+  Add a Condition',
                      style: TextStyle(color: Color(0xFF010101), fontSize: 15),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 18,),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isTextVisible = !isTextVisible; // Toggle the visibility state
                      });
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Show Option',style: TextStyle(color: Colors.blue,fontSize: 15,fontWeight: FontWeight.w500),),
                        if (isTextVisible) // Show text only if isTextVisible is true
                        Padding(
                          padding: const EdgeInsets.only(top: 15),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                width: (MediaQuery.sizeOf(context).width-50)*0.48,
                                child: Column(
                                  children: [
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('Entry Start Time',style: TextStyle(fontWeight: FontWeight.w400,fontSize: 13,color: Color(0xFF010101).withOpacity(0.56)),)
                                      ],
                                    ),
                                    SizedBox(height: 10,),
                                    GestureDetector(
                                      onTap: () async {
                                        final TimeOfDay? pickedTime = await showTimePicker(
                                          context: context,
                                          initialTime: TimeOfDay.now(),
                                        );
                                        if (pickedTime != null) {
                                          setState(() {
                                            selectedTime = DateTime(
                                              DateTime.now().year,
                                              DateTime.now().month,
                                              DateTime.now().day,
                                              pickedTime.hour,
                                              pickedTime.minute,
                                            );
                                          });
                                        }
                                      },
                                      child: Container(
                                        height: 48,
                                        width: 170,
                                        decoration: BoxDecoration(
                                          color: Color(0xFFD2EEED).withOpacity(0.44),
                                          borderRadius: BorderRadius.circular(12),
                                          border: Border.all(color: Color(0xff017E7A).withOpacity(0.2))
                                        ),
                                        child: Center(
                                          child: Text(
                                            selectedTime != null
                                                ? '${selectedTime!.hour}:${selectedTime!.minute.toString().padLeft(2, '0')}'
                                                : 'Select Time',
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 15,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 18,),
                              Container(
                                width: (MediaQuery.sizeOf(context).width-50)*0.48,
                                child: Column(
                                  children: [
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('Entry Stop Time',style: TextStyle(fontWeight: FontWeight.w400,fontSize: 13,color: Color(0xFF010101).withOpacity(0.56)),)
                                      ],
                                    ),
                                    SizedBox(height: 10,),
                                    GestureDetector(
                                      onTap: () async {
                                        final TimeOfDay? pickedTime = await showTimePicker(
                                          context: context,
                                          initialTime: TimeOfDay.now(),
                                        );
                                        if (pickedTime != null) {
                                          setState(() {
                                            selectedTime = DateTime(
                                              DateTime.now().year,
                                              DateTime.now().month,
                                              DateTime.now().day,
                                              pickedTime.hour,
                                              pickedTime.minute,
                                            );
                                          });
                                        }
                                      },
                                      child: Container(
                                        height: 48,
                                        width: 170,
                                        decoration: BoxDecoration(
                                            color: Color(0xFFD2EEED).withOpacity(0.44),
                                            borderRadius: BorderRadius.circular(12),
                                            border: Border.all(color: Color(0xff017E7A).withOpacity(0.2))
                                        ),
                                        child: Center(
                                          child: Text(
                                            selectedTime != null
                                                ? '${selectedTime!.hour}:${selectedTime!.minute.toString().padLeft(2, '0')}'
                                                : 'Select Time',
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 15,
                                              fontWeight: FontWeight.w400,
                                            ),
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
                      ],
                    ),
                  ),
                ],
              )






          ],
          ),
        ),
      )
    );
  }
}
