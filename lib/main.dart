import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home:HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

 double? bmiValue;
TextEditingController heightController = TextEditingController();
TextEditingController weightController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      body:bmiValue==null?buildInputUi():buildOutputUi()
      ),
    );
  }
  


  void calculatebmi() { 
    //BMI Formula: weight (kg) / [height (m)]^2
    double h = double.tryParse(heightController.text)!/100;
    double w = double.tryParse(weightController.text)!;
  
    setState(() {
       bmiValue = w / (h*h);
    print("BMI : $bmiValue");
    });
  }


  Widget buildInputUi() {
    return Column(
      children: [
        TextField(
          controller: heightController,
          decoration: InputDecoration(hintText: "Height in cm"),
        ),
        TextField(
          controller: weightController,
          decoration: InputDecoration(hintText: 'Weight in Kg'),
        ),
        MaterialButton(
          color: Colors.greenAccent,
          onPressed: checkanother,
          child: Text("Check Another"),
        )
      ],
    );
  }

  void checkanother() {
  }
  Widget buildOutputUi() {
    return Column(
      children: [
        Text("$bmiValue"),
        LinearPercentIndicator(percent:bmiValue! / 100),

        MaterialButton(
          color: Colors.greenAccent,
          onPressed: checkAnother,
          child: Text("Check Another"),


        )
      ],
    );
  }

  void checkAnother() {
    setState(() {
      heightController.text=" ";
      weightController.text=" ";
      bmiValue=null;
    });
  }
} 