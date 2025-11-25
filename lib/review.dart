import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:my_first_app/main.dart';
import 'package:url_launcher/url_launcher.dart';

class Review extends StatefulWidget {
  @override
  State<Review> createState() => _ReviewState();
}

class _ReviewState extends State<Review> {
  String? wChoose;
  DateTime? selectedDate;
  DateTime? selected1Date;
  bool isContainerClicked = false;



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
                'Review',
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
        padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    width: (MediaQuery.sizeOf(context).width-50)*0.48,
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Initial Capital',style: TextStyle(fontWeight: FontWeight.w400,fontSize: 14,color: Color(0xFF010101).withOpacity(0.56)),)
                          ],
                        ),
                        SizedBox(height: 10,),
                        SizedBox(
                          height: 48,
                          width: 170,
                          child: Container(
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: '10000',
                                hintStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),
                                filled: true,
                                fillColor: Color(0xFFEBF8F7).withOpacity(0.5),
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none
                                ),
                                focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(color: Color(0xff017E7A))
                                  // Set the border color when the field is focused
                                ),
                                contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 55.0),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20,),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    width: (MediaQuery.sizeOf(context).width-50)*0.48,
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Daily strategy cycle',style: TextStyle(fontWeight: FontWeight.w400,fontSize: 14,color: Color(0xFF010101).withOpacity(0.56)),)
                          ],
                        ),
                        SizedBox(height: 10,),
                        Container(
                          height: 48,
                          width: MediaQuery.of(context).size.width * 0.43,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Color(0xFFEBF8F7).withOpacity(0.5)
                          ),
                          child: Column(
                            children: [
                              DropdownButtonHideUnderline( // Hide the default underline
                                child: DropdownButton<String>( // Explicitly specify the type of DropdownButton
                                  hint: Text('Select cycle',style: TextStyle(fontSize: 14),), // Displayed initially before user selection
                                  value: wChoose,
                                  onChanged: (String? newValue) { // Ensure the type of newValue matches the type of valueChoose
                                    setState(() {
                                      wChoose = newValue; // Update the selected value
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
                ],
              ),
              SizedBox(height: 20,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Start Date',style: TextStyle(fontWeight: FontWeight.w400,fontSize: 14,color: Color(0xFF010101).withOpacity(0.56)),)
                        ],
                      ),
                      SizedBox(height: 10,),
                      Container(
                        width: (MediaQuery.of(context).size.width - 50) * 0.48,
                        height: 48,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Color(0xFFEBF8F7).withOpacity(0.5),
                        ),
                        child: InkWell(
                          onTap: () async {
                            final DateTime? pickedDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2000),
                              lastDate: DateTime(2100),
                              builder: (BuildContext context, Widget? child) {
                                return Theme(
                                  data: ThemeData.light().copyWith(
                                    colorScheme: ColorScheme.light(
                                      primary: Colors.teal, // Adjust as per your design
                                      onPrimary: Colors.white, // Adjust as per your design
                                    ),
                                    buttonTheme: ButtonThemeData(
                                      textTheme: ButtonTextTheme.primary,
                                    ),
                                  ),
                                  child: child!,
                                );
                              },
                            );
                            if (pickedDate != null) {
                              setState(() {
                                selected1Date = pickedDate;
                              });
                            }
                          },
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  selected1Date != null
                                      ? '${selected1Date!.day}/${selected1Date!.month}/${selected1Date!.year}'
                                      : 'Select Date',
                                  style: TextStyle(
                                    color: Colors.black.withOpacity(0.65), // Adjust as per your design
                                    fontSize: 15,
                                  ),
                                ),
                                SizedBox(width: 5,),
                                Icon(Icons.calendar_month,size: 18,color: Colors.black.withOpacity(0.65),)
                              ],
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Stop Date',style: TextStyle(fontWeight: FontWeight.w400,fontSize: 14,color: Color(0xFF010101).withOpacity(0.56)),)
                        ],
                      ),
                      SizedBox(height: 10,),
                    Container(
                      width: (MediaQuery.of(context).size.width - 50) * 0.48,
                      height: 48,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Color(0xFFEBF8F7).withOpacity(0.5),
                      ),
                      child: InkWell(
                        onTap: () async {
                          final DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2100),
                            builder: (BuildContext context, Widget? child) {
                              return Theme(
                                data: ThemeData.light().copyWith(
                                  colorScheme: ColorScheme.light(
                                    primary: Colors.teal, // Adjust as per your design
                                    onPrimary: Colors.white, // Adjust as per your design
                                  ),
                                  buttonTheme: ButtonThemeData(
                                    textTheme: ButtonTextTheme.primary,
                                  ),
                                ),
                                child: child!,
                              );
                            },
                          );
                          if (pickedDate != null) {
                            setState(() {
                              selectedDate = pickedDate;
                            });
                          }
                        },
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                selectedDate != null
                                    ? '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'
                                    : 'Select Date',
                                style: TextStyle(
                                  color: Colors.black.withOpacity(0.65), // Adjust as per your design
                                  fontSize: 15,
                                ),
                              ),
                              SizedBox(width: 5,),
                              Icon(Icons.calendar_month,size: 18,color: Colors.black.withOpacity(0.65),)
                            ],
                          ),
                        ),
                      ),
                    )

                    ],
                  )
                ],
              ),
              SizedBox(height: 20,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Add Description',style: TextStyle(fontWeight: FontWeight.w400,fontSize: 14,color: Color(0xFF010101).withOpacity(0.56)),),
                  SizedBox(height: 10,),
                  Container(
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Color(0xFFEBF8F7).withOpacity(0.5),
                    ),
                    child: TextField(
                      maxLines: null,
                      expands: true,
                      textAlignVertical: TextAlignVertical.top,
                      decoration: InputDecoration(
                        hintText: 'Description....',
                        hintStyle: TextStyle(fontWeight: FontWeight.w400,fontSize: 15,color: Color(0xFF010101).withOpacity(0.56)),
                        filled: true,
                        fillColor: Color(0xFFEBF8F7).withOpacity(0.9),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none
                        ),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Color(0xff017E7A))
                          // Set the border color when the field is focused
                        ),
                        contentPadding: EdgeInsets.only(left: 15,top: 6),
                        alignLabelWithHint: true,
                      ),
                    ),
                    )

                ],
              ),




            ],
          ),
        ),

      )
    );


  }
}