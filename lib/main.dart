import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var wtcontroller = TextEditingController();
  var ftcontroller = TextEditingController();
  var inController = TextEditingController();

  String result = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          "YOUR BMI",
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
      ),
      body: Container(
        color: Colors.blue[50],
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "BMI",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700),
            ),
            TextField(
              controller: wtcontroller,
              decoration: const InputDecoration(
                label: Text("Enter your weight in kgs"),
                prefixIcon: Icon(Icons.line_weight),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 11),
            TextField(
              controller: ftcontroller,
              decoration: const InputDecoration(
                label: Text("Enter your height in feet"),
                prefixIcon: Icon(Icons.height),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 11),
            TextField(
              controller: inController,
              decoration: const InputDecoration(
                label: Text("Enter your height in inches"),
                prefixIcon: Icon(Icons.height),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                var wt = wtcontroller.text;
                var ft = ftcontroller.text;
                var inch = inController.text;

                if (wt.isNotEmpty && ft.isNotEmpty && inch.isNotEmpty) {
                  var iwt = int.parse(wt);
                  var ift = int.parse(ft);
                  var iin = int.parse(inch);

                  var tin = (ift * 12) + iin;
                  var tcm = tin * 2.54;
                  var tm = tcm / 100;

                  var bmi = iwt / (tm * tm);
                  setState(() {
                    result = "Your BMI is ${bmi.toStringAsFixed(2)}";
                  });
                } else {
                  setState(() {
                    result = "⚠️ Please fill all the blanks";
                  });
                }
              },
              child: const Text("CALCULATE BMI"),
            ),
            const SizedBox(height: 20),
            Text(result, style: const TextStyle(fontSize: 25)),
          ],
        ),
      ),
    );
  }
}

// // ignore_for_file: avoid_unnecessary_containers, prefer_typing_uninitialized_variables, sized_box_for_whitespace

// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(home: HomePage());
//   }
// }

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   var wtcontroller = TextEditingController();
//   var ftcontroller = TextEditingController();
//   var inController = TextEditingController();
//   String result = " ";
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.blue,
//         title: Text(
//           " YOUR BMI",
//           style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700),
//         ),
//       ),
//       body: Padding(
//         padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 20),
//         child: Container(
//           color: Colors.white,

//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 "  BMI",
//                 style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700),
//               ),
//               TextField(
//                 controller: wtcontroller,
//                 decoration: InputDecoration(
//                   label: Text("Enter your weight in kgs"),
//                   prefixIcon: Icon(Icons.line_weight),
//                 ),
//                 keyboardType: TextInputType.number,
//               ),
//               SizedBox(height: 11),
//               TextField(
//                 controller: ftcontroller,
//                 decoration: InputDecoration(
//                   label: Text("Enter your height in feet"),
//                   prefixIcon: Icon(Icons.height),
//                 ),
//                 keyboardType: TextInputType.number,
//               ),
//               SizedBox(height: 11),
//               TextField(
//                 controller: inController,
//                 decoration: InputDecoration(
//                   label: Text("Enter your height in inches"),
//                   prefixIcon: Icon(Icons.height),
//                 ),
//                 keyboardType: TextInputType.number,
//               ),
//               SizedBox(height: 11),

//               ElevatedButton(
//                 onPressed: () {
//                   var wt = wtcontroller.text.toString();
//                   var ft = ftcontroller.text.toString();
//                   var inch = inController.text.toString();

//                   if (wt.isNotEmpty && ft.isNotEmpty && inch.isNotEmpty) {
//                     var iwt = int.parse(wt);
//                     var ift = int.parse(ft);
//                     var iin = int.parse(inch);

//                     var tin = (ift * 12) + 12;
//                     var tcm = tin * 2.54;
//                     var tm = tcm / 100;

//                     var bmi = iwt / (tm * tm);

//                     setState(() {
//                       result = "Your BMI is $bmi ";
//                     });
//                   } else {
//                     setState(() {
//                       Text("Please fill all the blanks ");
//                     });
//                   }
//                 },
//                 child: Text("BMI CALCULATED"),
//               ),

//               Text(result, style: TextStyle(fontSize: 40)),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
