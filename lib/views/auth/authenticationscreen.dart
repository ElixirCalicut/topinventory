import 'package:flutter/material.dart';
import 'package:topinv/core/controls/controlspage.dart';

_showPasswordModal(context) {
  showDialog(
    barrierDismissible: false,
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        child: Container(
          height: MediaQuery.of(context).size.height * 0.41,
          width: MediaQuery.of(context).size.width * 0.24,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // First container (1/6 height)
              Container(
                height: MediaQuery.of(context).size.height * 0.41 / 6,
                child: Image.asset(
                  'assets/images/password.png',
                  fit: BoxFit.fitHeight,
                  height: double
                      .infinity, // Choose the fit mode that suits your design
                ),
              ),

              // Second container (2/6 height)
              Container(
                height: MediaQuery.of(context).size.height * 0.41 / 6 * 2,
                color: Colors.white,
                child: Column(
                  children: [
                    // First Row
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text('Enter Counter Operations Password',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w500)),
                        ),
                      ],
                    ),
                    // Second Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            // padding: const EdgeInsets.all(8.0),
                            width: 320, // Specify the width as needed
                            height: 35, // Specify the height as needed
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: Colors.blue), // Add a black border
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: TextFormField(
                                controller: passwordController,
                                decoration: InputDecoration(
                                  hintText: 'Enter text',
                                  border: InputBorder
                                      .none, // Set InputBorder.none to remove TextFormField border
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Container(
                          height: 35,
                          width: 40,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: Colors.black),
                            // borderRadius: BorderRadius.circular(8.0),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              TextButton(
                                onPressed: () {},
                                child: Image.asset(
                                  'assets/images/bs.png',

                                  //size:25,// Replace 'fastfood_icon.png' with your actual image asset path.
                                  width:
                                  30.0, // Set the width to match the icon size (adjust this value as needed).
                                  height:
                                  30.0, // Set the height to match the icon size (adjust this value as needed).
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 10),
                        Container(
                          height: 35,
                          width: 50,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: Colors.black),
                            //borderRadius: BorderRadius.circular(8.0),
                          ),
                          child: Center(
                              child: TextButton(
                                  onPressed: () {
                                    passwordController.text = '';
                                  },
                                  child: const Text('Clear'))),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Container(
                height: MediaQuery.of(context).size.height * 0.41 / 6 * 0.1,
                color: Colors.deepPurple, // Replace with your content
              ),
              // Third container (2/6 height)
              Container(
                height: MediaQuery.of(context).size.height * 0.41 / 6 * 1.9,
                color: Color(0xFFD3C3DE),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        buildNumberButton('1'),
                        buildNumberButton('6'),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        buildNumberButton('2'),
                        buildNumberButton('7'),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        buildNumberButton('3'),
                        buildNumberButton('8'),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        buildNumberButton('4'),
                        buildNumberButton('9'),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        buildNumberButton('5'),
                        buildNumberButton('0'),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        buildNumberButton1('k'),
                      ],
                    ),
                  ],
                ),
              ),

              // Fourth container (1/6 height)
              Container(
                height: MediaQuery.of(context).size.height * 0.41 / 6,
                color: Colors.grey.shade400,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 40,
                      width: 110,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.grey.shade400,
                          width: 1.0,
                        ),
                        color: Colors.white,
                      ),
                      child: TextButton(
                          onPressed: () async {

                          },
                          child: Row(children: [
                            Padding(
                              padding: const EdgeInsets.all(1.0),
                              child: Image.asset(
                                'assets/images/tick.png', // Replace 'fastfood_icon.png' with your actual image asset path.
                                // width: 30.0, // Set the width to match the icon size (adjust this value as needed).
                                // height: 30.0, // Set the height to match the icon size (adjust this value as needed).
                              ),
                            ),
                            SizedBox(width: 5),
                            Padding(
                                padding: const EdgeInsets.all(1.0),
                                child: const Text('OK',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700))),
                          ])),
                    ),
                    const SizedBox(
                        width: 10.0), // Add some space between the buttons
                    Container(
                      height: 40,
                      width: 110,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.grey.shade400,
                          width: 1.0,
                        ),
                        color: Colors.white,
                      ),
                      child: TextButton(
                          onPressed: () {
                            // Handle button 2 press
                            Navigator.of(context).pop();
                          },
                          child: Row(children: [
                            Padding(
                              padding: const EdgeInsets.all(1.0),
                              child: Image.asset(
                                'assets/images/sales21.png', // Replace 'fastfood_icon.png' with your actual image asset path.
                                // width: 30.0, // Set the width to match the icon size (adjust this value as needed).
                                // height: 30.0, // Set the height to match the icon size (adjust this value as needed).
                              ),
                            ),
                            SizedBox(width: 5),
                            Padding(
                                padding: const EdgeInsets.all(1.0),
                                child: const Text('Cancel',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700))),
                          ])),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
Container buildNumberButton1(String label) {
  return Container(
    height: 100,
    width: 100,
    decoration: BoxDecoration(
      color: Colors.white,
      // borderRadius: BorderRadius.circular(8.0),
      border: Border.all(color: Colors.black),
    ),
    child: TextButton(
      onPressed: () {
        // Handle button press (you can customize this logic)

      },
      style: ButtonStyle(
        overlayColor: MaterialStateProperty.all<Color>(Colors.transparent),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Image.asset(
          'assets/images/keyboard.png',
          width: 40, // Adjust the width of the image as needed
          height: 40, // Adjust the height of the image as needed
          //color: Colors.black, // Set the color of the image
        ),
      ),
    ),
  );
}
Container buildNumberButton(String label) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      // borderRadius: BorderRadius.circular(8.0),
      border: Border.all(color: Colors.black),
    ),
    child: TextButton(
      onPressed: () {
       // setState(() {
          passwordController.text = passwordController.text + label;
      //  });

        // Handle button press (you can customize this logic)

      },
      style: ButtonStyle(
        overlayColor: MaterialStateProperty.all<Color>(Colors.transparent),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(
          label,
          style: TextStyle(color: Colors.black),
        ),
      ),
    ),
  );
}