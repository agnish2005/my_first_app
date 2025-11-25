import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Conditions2 extends StatefulWidget {
  @override
  State<Conditions2> createState() => _Conditions2State();
}

class _Conditions2State extends State<Conditions2> {
  TextEditingController _textEditingController = TextEditingController();
  List<String> suggestions = [
    'Phase Power Moving Average\nPhase Power Moving Average',
    'Money Flow Index\nMoney Flow Index',
    'Ulcer\nUlcer',
    'Phase Power Moving Average\nPhase Power Moving Average',
    'Phase Power Moving Average\nPhase Power Moving Average',
    'Phase Power Moving Average\nPhase Power Moving Average',
    'Phase Power Moving Average\nPhase Power Moving Average',
    'Phase Power Moving Average\nPhase Power Moving Average',
    'Phase Power Moving Average\nPhase Power Moving Average',
  ];

  @override
  void dispose() {
    _textEditingController.dispose();
    super.dispose();
  }

  void updateList(String value) {
    // If the value is null or empty, show all suggestions
    if (value.isEmpty) {
      setState(() {
        suggestions = getSuggestions('');
      });
    } else {
      // Otherwise, update suggestions list based on input value
      setState(() {
        suggestions = getSuggestions(value);
      });
    }
  }

  List<String> getSuggestions(String input) {
    // Implement logic to filter suggestions based on input
    // This can be customized as per your requirements
    // For demonstration, I'm returning the original list here
    return suggestions.where((suggestion) => suggestion.toLowerCase().contains(input.toLowerCase())).toList();[
      'Phase Power Moving Average\nPhase Power Moving Average',
      'Money Flow Index\nMoney Flow Index',
      'Ulcer\nUlcer'
    ];

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 50),
              child: Container(
                height: 40,
                width: double.infinity,
                color: Colors.grey.shade100,
                child: Padding(
                  padding: const EdgeInsets.only(right: 20, left: 50),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Spacer(),
                      Text(
                        'Conditions',
                        style: TextStyle(fontWeight: FontWeight.w600, fontSize: 17),
                      ),
                      Spacer(),
                      IconButton(
                        icon: Icon(Icons.close),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _textEditingController,
                    onChanged: (value) {
                      // Call function to update list based on input
                      updateList(value);
                    },
                    decoration: InputDecoration(
                      hintText: 'What would you like to add?',
                      hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 15, fontWeight: FontWeight.w400),
                      filled: true,
                      fillColor: Color(0xFFE1E1E1).withOpacity(0.3),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.black.withOpacity(0.1)),
                      ),
                      contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                    ),
                  ),


                  ListView.builder(
                    shrinkWrap: true,
                    itemCount: suggestions.length,
                    itemBuilder: (BuildContext context, int index) {
                      // Split suggestions by newline character
                      List<String> suggestionLines = suggestions[index].split('\n');
                      return GestureDetector(
                        onTap: () {
                          // Clear the text field
                          _textEditingController.clear();
                          // Update the list to show all suggestions
                          setState(() {
                            suggestions = getSuggestions('');
                          });
                          // Update the text field with the selected suggestion
                          setState(() {
                            _textEditingController.text = suggestions[index];
                          });
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Apply style to the first suggestion
                            Text(
                              suggestionLines[0],
                              style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            // Apply style to the second suggestion line
                            Text(
                              suggestionLines[1],
                              style: TextStyle(color: Colors.grey.shade400, fontSize: 14, fontWeight: FontWeight.normal), // Style for suggestion 2
                            ),
                            SizedBox(height: 15,),
                          ],
                        ),
                      );
                    },
                  ),





                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


