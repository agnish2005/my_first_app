import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:my_first_app/main.dart';

class Add extends StatefulWidget {
  @override
  State<Add> createState() => _AddState();
}

class _AddState extends State<Add> {
  bool isDashPressed = false;
  bool isBoardPressed = false;
  bool isAnimalPressed = false;
  bool isBirdPressed = false;
  bool isAmolPressed = false;
  bool isAmitPressed = false;
  bool isAgnishPressed = false;
  bool isSanketPressed = false;
  bool isSanjayPressed = false;
  bool isSangitaPressed = false;
  bool isNamanPressed = false;
  bool isPrasadPressed = false;
  bool isAmanPressed = false;
  bool isRamanPressed = false;
  bool isTamanPressed = false;
  String? valueChoose;
  String? doubleChoose;
  String? trippleChoose;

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
                'Position',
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
                          isDashPressed = true;
                          isBoardPressed = false;
                        });
                      },
                          style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.resolveWith<Color>(
                                  (Set<MaterialState> states) {
                                // Check if the button is pressed
                                if (isDashPressed) {
                                  return Color(0xFF01BAAC); // Set the background color to black if pressed
                                } else {
                                  return Color(0xFFEBF8F7).withOpacity(0.5); // Set the default background color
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
                          isDashPressed = false;
                          isBoardPressed = true;
                        });
                      },
            
                          style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.resolveWith<Color>(
                                  (Set<MaterialState> states) {
                                // Check if the button is pressed
                                if (isBoardPressed) {
                                  return Color(0xFF01BAAC); // Set the background color to black if pressed
                                } else {
                                  return Color(0xFFEBF8F7).withOpacity(0.5); // Set the default background color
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: (MediaQuery.sizeOf(context).width-50)*0.48,
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Select Segment',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 13,color: Color(0xFF010101).withOpacity(0.56)),)
                            ],
                          ),
                          SizedBox(height: 5,),
                          Container(
                            height: 48,
                            width: MediaQuery.of(context).size.width * 0.43,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Color(0xFFEBF8F7).withOpacity(0.5)
                            ),
                            child: Column(
                              children: [
                                DropdownButtonHideUnderline( // Hide the default underline
                                  child: DropdownButton<String>( // Explicitly specify the type of DropdownButton
                                    hint: Text('Select Segment',style: TextStyle(fontSize: 14),), // Displayed initially before user selection
                                    value: valueChoose,
                                    onChanged: (String? newValue) { // Ensure the type of newValue matches the type of valueChoose
                                      setState(() {
                                        valueChoose = newValue; // Update the selected value
                                      });
                                    },
                                    items: [
                                      DropdownMenuItem(
                                        value: 'Item 1',
                                        child: Text('Item 1'),
                                      ),
                                      DropdownMenuItem(
                                        value: 'Item 2',
                                        child: Text('Item 2'),
                                      ),
                                      DropdownMenuItem(
                                        value: 'Item 3',
                                        child: Text('Item 3'),
                                      ),
                                      DropdownMenuItem(
                                        value: 'Item 4',
                                        child: Text('Item 4'),
                                      ),
                                      DropdownMenuItem(
                                        value: 'Item 5',
                                        child: Text('Item 5'),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          )
            
            
            
            
            
                        ],
                      ),
                    ),
            
                    Container(
                      width: (MediaQuery.sizeOf(context).width-50)*0.48,
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Select Exchange',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 13,color: Color(0xFF010101).withOpacity(0.56)),)
                            ],
                          ),
                          SizedBox(height: 5,),
                          Container(
                            height: 48,
                            width: MediaQuery.of(context).size.width * 0.43,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Color(0xFFEBF8F7).withOpacity(0.5)
                            ),
                            child: Column(
                              children: [
                                DropdownButtonHideUnderline( // Hide the default underline
                                  child: DropdownButton<String>( // Explicitly specify the type of DropdownButton
                                    hint: Text('Select Exchange',style: TextStyle(fontSize: 14),), // Displayed initially before user selection
                                    value: doubleChoose,
                                    onChanged: (String? newValue) { // Ensure the type of newValue matches the type of valueChoose
                                      setState(() {
                                        doubleChoose = newValue; // Update the selected value
                                      });
                                    },
                                    items: [
                                      DropdownMenuItem(
                                        value: 'Item f',
                                        child: Text('Item f'),
                                      ),
                                      DropdownMenuItem(
                                        value: 'Item g',
                                        child: Text('Item g'),
                                      ),
                                      DropdownMenuItem(
                                        value: 'Item h',
                                        child: Text('Item h'),
                                      ),
                                      DropdownMenuItem(
                                        value: 'Item i',
                                        child: Text('Item i'),
                                      ),
                                      DropdownMenuItem(
                                        value: 'Item j',
                                        child: Text('Item j'),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
            
                        ],
                      ),
                    )
                  ],
                ),
                SizedBox(height: 18,),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Chart Type',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 14,color: Color(0xFF010101)),)
                  ],
                ),
                SizedBox(height: 12,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      height:48,
                      width: MediaQuery.of(context).size.width * 0.43,
                      child: OutlinedButton(onPressed: (){
                        setState(() {
                          isAnimalPressed = true;
                          isBirdPressed = false;
                        });
                      },
                          style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.resolveWith<Color>(
                                  (Set<MaterialState> states) {
                                // Check if the button is pressed
                                if (isAnimalPressed) {
                                  return Color(0xFF01BAAC); // Set the background color to black if pressed
                                } else {
                                  return Color(0xFFEBF8F7).withOpacity(0.5); // Set the default background color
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
                          child: Text('Candlestick',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF272A30)),)),
                    ),
                    SizedBox(
                      height:48,
                      width: MediaQuery.of(context).size.width * 0.43,
                      child: OutlinedButton(onPressed: (){
                        setState(() {
                          isAnimalPressed = false;
                          isBirdPressed = true;
                        });
                      },
            
                          style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.resolveWith<Color>(
                                  (Set<MaterialState> states) {
                                // Check if the button is pressed
                                if (isBirdPressed) {
                                  return Color(0xFF01BAAC); // Set the background color to black if pressed
                                } else {
                                  return Color(0xFFEBF8F7).withOpacity(0.5); // Set the default background color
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
                          child: Text('Heiki-Ashi',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF272A30)),)),
                    )
                  ],
                ),
                SizedBox(height: 18,),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Time Frame',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 14,color: Color(0xFF010101)),)
                  ],
                ),
                SizedBox(height: 12,),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      SizedBox(
                        height:48,
                        width: MediaQuery.of(context).size.width * 0.2,
                        child: OutlinedButton(onPressed: (){
                          setState(() {
                            isAmolPressed = true;
                            isAmitPressed = false;
                            isAgnishPressed = false;
                            isSanketPressed = false;
                            isSanjayPressed = false;
                            isSangitaPressed = false;
                            isNamanPressed = false;
                            isPrasadPressed = false;
                          });
                        },
                            style: ButtonStyle(
                              backgroundColor: MaterialStateProperty.resolveWith<Color>(
                                    (Set<MaterialState> states) {
                                  // Check if the button is pressed
                                  if (isAmolPressed) {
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
                            child: Text('1 MIN',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 10,color: Color(0xFF272A30)),)),
                      ),
                      SizedBox(width: 5,),
                      SizedBox(
                        height:48,
                        width: MediaQuery.of(context).size.width * 0.2,
                        child: OutlinedButton(onPressed: (){
                          setState(() {
                            isAmolPressed = false;
                            isAmitPressed = true;
                            isAgnishPressed = false;
                            isSanketPressed = false;
                            isSanjayPressed = false;
                            isSangitaPressed = false;
                            isNamanPressed = false;
                            isPrasadPressed = false;
                          });
                        },
            
                            style: ButtonStyle(
                              backgroundColor: MaterialStateProperty.resolveWith<Color>(
                                    (Set<MaterialState> states) {
                                  // Check if the button is pressed
                                  if (isAmitPressed) {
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
                            child: Text('3 MIN',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 10,color: Color(0xFF272A30)),)),
                      ),
                      SizedBox(width: 5,),
                      SizedBox(
                        height:48,
                        width: MediaQuery.of(context).size.width * 0.2,
                        child: OutlinedButton(onPressed: (){
                          setState(() {
                            isAmolPressed = false;
                            isAmitPressed = false;
                            isAgnishPressed = true;
                            isSanketPressed = false;
                            isSanjayPressed = false;
                            isSangitaPressed = false;
                            isNamanPressed = false;
                            isPrasadPressed = false;
                          });
                        },
            
                            style: ButtonStyle(
                              backgroundColor: MaterialStateProperty.resolveWith<Color>(
                                    (Set<MaterialState> states) {
                                  // Check if the button is pressed
                                  if (isAgnishPressed) {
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
                            child: Text('5 MIN',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 10,color: Color(0xFF272A30)),)),
                      ),
                      SizedBox(width: 5,),
                      SizedBox(
                        height:48,
                        width: MediaQuery.of(context).size.width * 0.2,
                        child: OutlinedButton(onPressed: (){
                          setState(() {
                            isAmolPressed = false;
                            isAmitPressed = false;
                            isAgnishPressed = false;
                            isSanketPressed = true;
                            isSanjayPressed = false;
                            isSangitaPressed = false;
                            isNamanPressed = false;
                            isPrasadPressed = false;
                          });
                        },
            
                            style: ButtonStyle(
                              backgroundColor: MaterialStateProperty.resolveWith<Color>(
                                    (Set<MaterialState> states) {
                                  // Check if the button is pressed
                                  if (isSanketPressed) {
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
                            child: Text('10 MIN',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 9.21,color: Color(0xFF272A30)),)),
                      ),
                      SizedBox(width: 5,),
                      SizedBox(
                        height:48,
                        width: MediaQuery.of(context).size.width * 0.2,
                        child: OutlinedButton(onPressed: (){
                          setState(() {
                            isAmolPressed = false;
                            isAmitPressed = false;
                            isAgnishPressed = false;
                            isSanketPressed = false;
                            isSanjayPressed = true;
                            isSangitaPressed = false;
                            isNamanPressed = false;
                            isPrasadPressed = false;
                          });
                        },
            
                            style: ButtonStyle(
                              backgroundColor: MaterialStateProperty.resolveWith<Color>(
                                    (Set<MaterialState> states) {
                                  // Check if the button is pressed
                                  if (isSanjayPressed) {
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
                            child: Text('15 MIN',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 9.21,color: Color(0xFF272A30)),)),
                      ),
                      SizedBox(width: 5,),
                      SizedBox(
                        height:48,
                        width: MediaQuery.of(context).size.width * 0.2,
                        child: OutlinedButton(onPressed: (){
                          setState(() {
                            isAmolPressed = false;
                            isAmitPressed = false;
                            isAgnishPressed = false;
                            isSanketPressed = false;
                            isSanjayPressed = false;
                            isSangitaPressed = true;
                            isNamanPressed = false;
                            isPrasadPressed = false;
                          });
                        },
            
                            style: ButtonStyle(
                              backgroundColor: MaterialStateProperty.resolveWith<Color>(
                                    (Set<MaterialState> states) {
                                  // Check if the button is pressed
                                  if (isSangitaPressed) {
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
                            child: Text('30 MIN',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 9.21,color: Color(0xFF272A30)),)),
                      ),
                      SizedBox(width: 5,),
                      SizedBox(
                        height:48,
                        width: MediaQuery.of(context).size.width * 0.2,
                        child: OutlinedButton(onPressed: (){
                          setState(() {
                            isAmolPressed = false;
                            isAmitPressed = false;
                            isAgnishPressed = false;
                            isSanketPressed = false;
                            isSanjayPressed = false;
                            isSangitaPressed = false;
                            isNamanPressed = true;
                            isPrasadPressed = false;
                          });
                        },
            
                            style: ButtonStyle(
                              backgroundColor: MaterialStateProperty.resolveWith<Color>(
                                    (Set<MaterialState> states) {
                                  // Check if the button is pressed
                                  if (isNamanPressed) {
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
                            child: Text('HOUR',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 10,color: Color(0xFF272A30)),)),
                      ),
                      SizedBox(width: 5,),
                      SizedBox(
                        height:48,
                        width: MediaQuery.of(context).size.width * 0.2,
                        child: OutlinedButton(onPressed: (){
                          setState(() {
                            isAmolPressed = false;
                            isAmitPressed = false;
                            isAgnishPressed = false;
                            isSanketPressed = false;
                            isSanjayPressed = false;
                            isSangitaPressed = false;
                            isNamanPressed = false;
                            isPrasadPressed = true;
                          });
                        },
            
                            style: ButtonStyle(
                              backgroundColor: MaterialStateProperty.resolveWith<Color>(
                                    (Set<MaterialState> states) {
                                  // Check if the button is pressed
                                  if (isPrasadPressed) {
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
                            child: Text('DAY',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 10,color: Color(0xFF272A30)),)),
                      )
                    ],
                  ),
                ),
                SizedBox(height: 18,),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Order Type',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 14,color: Color(0xFF010101)),)
                  ],
                ),
                SizedBox(height: 18,),
                Row(
                  children: [
                    SizedBox(
                      height:48,
                      width: MediaQuery.of(context).size.width * 0.27,
                      child: OutlinedButton(onPressed: (){
                        setState(() {
                          isAmanPressed = true;
                          isRamanPressed = false;
                          isTamanPressed = false;
                        });
                      },
                          style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.resolveWith<Color>(
                                  (Set<MaterialState> states) {
                                // Check if the button is pressed
                                if (isAmanPressed) {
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
                          child: Text('MIS',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF272A30)),)),
                    ),
                    SizedBox(width: 17,),
                    SizedBox(
                      height:48,
                      width: MediaQuery.of(context).size.width * 0.27,
                      child: OutlinedButton(onPressed: (){
                        setState(() {
                          isAmanPressed = false;
                          isRamanPressed = true;
                          isTamanPressed = false;
                        });
                      },
            
                          style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.resolveWith<Color>(
                                  (Set<MaterialState> states) {
                                // Check if the button is pressed
                                if (isRamanPressed) {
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
                          child: Text('CNC',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF272A30)),)),
                    ),
                    SizedBox(width: 17,),
                    SizedBox(
                      height:48,
                      width: MediaQuery.of(context).size.width * 0.27,
                      child: OutlinedButton(onPressed: (){
                        setState(() {
                          isAmanPressed = false;
                          isRamanPressed = false;
                          isTamanPressed = true;
                        });
                      },
            
                          style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.resolveWith<Color>(
                                  (Set<MaterialState> states) {
                                // Check if the button is pressed
                                if (isTamanPressed) {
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
                          child: Text('NRML',style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w500,fontSize: 15,color: Color(0xFF272A30)),)),
                    ),
                  ],
                ),
                SizedBox(height: 18,),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Quantity',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 16,color: Color(0xFF010101)),)
                  ],
                ),
                SizedBox(height: 18,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: (MediaQuery.sizeOf(context).width-50)*0.5,
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Quantity ( in lots )',style: TextStyle(fontWeight: FontWeight.w400,fontSize: 14,color: Color(0xFF010101).withOpacity(0.56)),)
                            ],
                          ),
                          SizedBox(height: 10,),
                          SizedBox(
                            height: 48,
                            width: 170,
                            child: Container(
            
                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: '0',
                                  hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                                  filled: true,
                                  fillColor: Color(0xFFD2EEED).withOpacity(0.44),
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(4),
                                      borderSide: BorderSide.none
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(4),
                                      borderSide: BorderSide(color: Color(0xff017E7A))
                                    // Set the border color when the field is focused
                                  ),
                                  contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Container(
                      width: (MediaQuery.sizeOf(context).width-50)*0.5,
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Max Allocation',style: TextStyle(fontWeight: FontWeight.w400,fontSize: 14,color: Color(0xFF010101).withOpacity(0.56)),)
                            ],
                          ),
                          SizedBox(height: 10,),
                          SizedBox(
                            height: 48,
                            width: 170,
                            child: Container(

                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: '0',
                                  hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                                  filled: true,
                                  fillColor: Color(0xFFD2EEED).withOpacity(0.44),
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(4),
                                      borderSide: BorderSide.none
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(4),
                                      borderSide: BorderSide(color: Color(0xff017E7A))
                                    // Set the border color when the field is focused
                                  ),
                                  contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 18,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: (MediaQuery.sizeOf(context).width-50)*0.5,
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Quantity ( in lots )',style: TextStyle(fontWeight: FontWeight.w400,fontSize: 14,color: Color(0xFF010101).withOpacity(0.56)),)
                            ],
                          ),
                          SizedBox(height: 10,),
                          SizedBox(
                            height: 48,
                            width: 170,
                            child: Container(

                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: '0',
                                  hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                                  filled: true,
                                  fillColor: Color(0xFFD2EEED).withOpacity(0.44),
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(4),
                                      borderSide: BorderSide.none
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(4),
                                      borderSide: BorderSide(color: Color(0xff017E7A))
                                    // Set the border color when the field is focused
                                  ),
                                  contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Container(
                      width: (MediaQuery.sizeOf(context).width-50)*0.48,
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Select Exchange',style: TextStyle(fontWeight: FontWeight.w400,fontSize: 14,color: Color(0xFF010101).withOpacity(0.56)),)
                            ],
                          ),
                          SizedBox(height: 10,),
                          Container(
                            height: 48,
                            width: MediaQuery.of(context).size.width * 0.43,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4),
                                color: Color(0xffD2EEED).withOpacity(0.44)
                            ),
                            child: Column(
                              children: [
                                DropdownButtonHideUnderline( // Hide the default underline
                                  child: DropdownButton<String>( // Explicitly specify the type of DropdownButton
                                    hint: Text('Select Exchange',style: TextStyle(fontSize: 12),), // Displayed initially before user selection
                                    value: trippleChoose,
                                    onChanged: (String? newValue) { // Ensure the type of newValue matches the type of valueChoose
                                      setState(() {
                                        trippleChoose = newValue; // Update the selected value
                                      });
                                    },
                                    items: [
                                      DropdownMenuItem(
                                        value: 'A',
                                        child: Text('A'),
                                      ),
                                      DropdownMenuItem(
                                        value: 'B',
                                        child: Text('B'),
                                      ),
                                      DropdownMenuItem(
                                        value: 'C',
                                        child: Text('C'),
                                      ),
                                      DropdownMenuItem(
                                        value: 'D',
                                        child: Text('D'),
                                      ),
                                      DropdownMenuItem(
                                        value: 'E',
                                        child: Text('E'),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
                SizedBox(height: 18,),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.9,
                  height: 45,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Color(0xFF01BAAC),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      side: BorderSide.none,
                    ),
                    child: Text('Next',style: TextStyle(color: Colors.black),),
                  ),
                ),



              ],
            ),
          ),
        )
    );
  }
}