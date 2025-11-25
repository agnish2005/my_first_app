import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/widgets.dart';
import 'package:my_first_app/add.dart';
import 'package:my_first_app/conditions2.dart';
import 'package:my_first_app/exit.dart';
import 'package:my_first_app/main.dart';
import 'package:my_first_app/new.dart';
import 'package:my_first_app/review.dart';
import 'package:url_launcher/url_launcher.dart';

class StrategyBuilder extends StatefulWidget {
  @override
  State<StrategyBuilder> createState() => _StrategyBuilderState();
}

class _StrategyBuilderState extends State<StrategyBuilder> {
int currentStep = 0;
continueStep(){
  if (currentStep<5) {
    setState(() {
      currentStep = currentStep + 1;
    });
  }
}
cancelStep(){
  if (currentStep>0){
    setState(() {
      currentStep = currentStep -1;
    });
  }
}
onStepTapped(int value){
  setState(() {
    currentStep = value;
  });
}
Widget controlsBuilder(context, details) {
  // Define variables for different buttons
  Widget backButton = ElevatedButton(
    onPressed: details.onStepCancel,
    style: ButtonStyle(
      backgroundColor: MaterialStateProperty.all<Color>(Colors.grey),
      // Set the background color
      shape: MaterialStateProperty.all<RoundedRectangleBorder>(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          // Set the border radius
          // You can also specify other properties such as side if you want a border
        ),
      ),
    ),
    child: Text(
      'Back',
      style: TextStyle(color: Colors.white),
    ),
  );

  Widget nextButton = ElevatedButton(
    onPressed: details.onStepContinue,
    style: ButtonStyle(
      backgroundColor: MaterialStateProperty.all<Color>(Colors.blue),
      // Set the background color
      shape: MaterialStateProperty.all<RoundedRectangleBorder>(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          // Set the border radius
          // You can also specify other properties such as side if you want a border
        ),
      ),
    ),
    child: Text(
      'Next',
      style: TextStyle(color: Colors.white),
    ),
  );

  // Switch based on current step index to return appropriate button
  switch (currentStep) {
    case 0: return Row(
      children: [
        nextButton,
      ],
    );
    case 1:
      return Row(
        children: [
          ElevatedButton(onPressed: (){
            Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Add()
                ));
          },
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all<
                    Color>(Color(0xFF069F9F)),
                // Set the background color
                shape: MaterialStateProperty.all<
                    RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                        10), // Set the border radius
                    // You can also specify other properties such as side if you want a border
                  ),
                ),
              ),
              child: Text('Add', style: TextStyle(
                  color: Color(0xFFFFFFFF)),)),
        ],
      );
    case 2:
      return Row(
        children: [
          ElevatedButton(onPressed: (){
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => NewPage()
                ));
          },
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all<
                    Color>(Color(0xFF069F9F)),
                // Set the background color
                shape: MaterialStateProperty.all<
                    RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                        10), // Set the border radius
                    // You can also specify other properties such as side if you want a border
                  ),
                ),
              ),
              child: Text('Add', style: TextStyle(
                  color: Color(0xFFFFFFFF)),)),
        ],
      );
    case 3:
      return Row(
        children: [
          ElevatedButton(onPressed: (){
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => ExitPage()
                ));
          },
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all<
                    Color>(Color(0xFF069F9F)),
                // Set the background color
                shape: MaterialStateProperty.all<
                    RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                        10), // Set the border radius
                    // You can also specify other properties such as side if you want a border
                  ),
                ),
              ),
              child: Text('Add', style: TextStyle(
                  color: Color(0xFFFFFFFF)),)),
        ],
      );
    case 4:
      return Row(
        children: [
          ElevatedButton(onPressed: (){
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => Review()
                ));
          },
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all<
                    Color>(Color(0xFF069F9F)),
                // Set the background color
                shape: MaterialStateProperty.all<
                    RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                        10), // Set the border radius
                    // You can also specify other properties such as side if you want a border
                  ),
                ),
              ),
              child: Text('Add', style: TextStyle(
                  color: Color(0xFFFFFFFF)),)),
        ],
      );
    default:
      return backButton;
  }
}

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
              'Strategy Builder',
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
      body: Column(
        children: [
          SizedBox(height: 25,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Let’s get',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w800,fontFamily: 'Poppins',color: Color(0xff082431)),),
              SizedBox(width: 5,),
              Text('Started',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w800,fontFamily: 'Poppins',color: Color(0xff069F9F)),)
            ],
          ),
          Column(
            children: [
              Text('Start your Algo journey with us,',style: TextStyle(color: Color(0xff6B6B6B)),),
              Text('create your own strategy',style: TextStyle(color: Color(0xff6B6B6B)),)
            ],
          ),
          Stepper(
            currentStep: currentStep,
              onStepContinue: continueStep,
              onStepCancel: cancelStep,
              onStepTapped: onStepTapped,
              controlsBuilder: controlsBuilder,
              steps: [
                Step(
                  title: const Text('Checking your eligibility'),
                  content:const Text('You don’t have required subscription to build your own strategy.'),
                  isActive: currentStep>=0,
                  state: currentStep > 0 ? StepState.complete : StepState.indexed,
                ),
                Step(title: const Text('Add your instruments'), content: const Text('Click on below button to select your exchange and instrument'),isActive: currentStep>=1,state: currentStep > 1 ? StepState.complete : StepState.indexed,
                ),
                Step(title: const Text('Entry Conditions'), content: const Text(''),isActive: currentStep>=2,state: currentStep > 2 ? StepState.complete : StepState.indexed,
                ),
                Step(title: const Text('Exit Conditions'), content: const Text(''),isActive: currentStep>=3,state: currentStep > 3 ? StepState.complete : StepState.indexed,
                ),
                Step(title: const Text('Review your strategy'), content: const Text(''),isActive: currentStep>=4,state: currentStep > 4 ? StepState.complete : StepState.indexed,
                ),
              ])
        ],
      ),
    );
  }
}
