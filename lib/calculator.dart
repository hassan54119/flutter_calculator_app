import 'package:calculator/components/button.dart';
import 'package:calculator/components/text.dart';
import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  void equalPress() {
    {
      String finalInput = userinput.replaceAll('x', '*');
      Parser p = Parser();
      Expression expression = p.parse(finalInput);
      ContextModel contextModel = ContextModel();
      double eval = expression.evaluate(EvaluationType.REAL, contextModel);
      result = eval.toString();
    }
  }

  var userinput = "";
  var result = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff54372f),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 250, left: 270),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  userinput.toString(),
                  style: TextStyle(color: Colors.white, fontSize: 30),
                ),
                Text(
                  result.toString(),
                  style: TextStyle(color: Colors.white, fontSize: 30),
                ),
              ],
            ),
          ),
          //SizedBox(height: 20),
          Row(
            children: [
              SizedBox(width: 15),
              Mybutton(
                textie: "AC",
                color1: Color(0xffb98768),
                onpress: () {
                  userinput = "";
                  result = "";
                  setState(() {});
                },
              ),
              Mybutton(
                textie: "DEL",
                color1: Color(0xffb98768),
                onpress: () {
                  userinput = userinput.substring(0, userinput.length - 1);
                  setState(() {
                    
                  });
                },
              ),
              Mybutton(
                textie: "%",
                color1: Color(0xffb98768),
                onpress: () {
                  userinput += "%";
                  setState(() {});
                },
              ),
              Mybutton(
                textie: "/",
                color1: Colors.amber,
                onpress: () {
                  userinput += "/";
                  setState(() {});
                },
              ),
            ],
          ),
          Row(
            children: [
              SizedBox(width: 15),
              Mybutton(
                textie: "7",
                color1: Color.fromARGB(255, 255, 208, 179),
                onpress: () {
                  userinput += "7";
                  setState(() {});
                },
              ),
              Mybutton(
                textie: "8",
                color1: Color.fromARGB(255, 255, 208, 179),
                onpress: () {
                  userinput += "8";
                  setState(() {});
                },
              ),
              Mybutton(
                textie: "9",
                color1: Color.fromARGB(255, 255, 208, 179),
                onpress: () {
                  userinput += "9";
                  setState(() {});
                },
              ),
              Mybutton(
                textie: "x",
                color1: Colors.amber,
                onpress: () {
                  userinput += "x";
                  setState(() {});
                },
              ),
            ],
          ),
          Row(
            children: [
              SizedBox(width: 15),
              Mybutton(
                textie: "4",
                color1: Color.fromARGB(255, 255, 208, 179),
                onpress: () {
                  userinput += "4";
                  setState(() {});
                },
              ),
              Mybutton(
                textie: "5",
                color1: Color.fromARGB(255, 255, 208, 179),
                onpress: () {
                  userinput += "5";
                  setState(() {});
                },
              ),
              Mybutton(
                textie: "6",
                color1: Color.fromARGB(255, 255, 208, 179),
                onpress: () {
                  userinput += "6";
                  setState(() {});
                },
              ),
              Mybutton(
                textie: "-",
                color1: Colors.amber,
                onpress: () {
                  userinput += "-";
                  setState(() {});
                },
              ),
            ],
          ),
          Row(
            children: [
              SizedBox(width: 15),

              Mybutton(
                textie: "1",
                color1: Color.fromARGB(255, 255, 208, 179),
                onpress: () {
                  userinput += "1";
                  setState(() {});
                },
              ),
              Mybutton(
                textie: "2",
                color1: Color.fromARGB(255, 255, 208, 179),
                onpress: () {
                  userinput += "2";
                  setState(() {});
                },
              ),
              Mybutton(
                textie: "3",
                color1: Color.fromARGB(255, 255, 208, 179),
                onpress: () {
                  userinput += "3";
                  setState(() {});
                },
              ),
              Mybutton(
                textie: "+",
                color1: Colors.amber,
                onpress: () {
                  userinput += "+";
                  setState(() {});
                },
              ),
            ],
          ),
          Row(
            children: [
              SizedBox(width: 27),
              InkWell(
                onTap: () {
                  userinput += "0";
                  setState(() {});
                },
                child: Container(
                  width: 165,
                  height: 70,

                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 255, 208, 179),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Center(child: Text("0", style: AppStyles.stylo)),
                ),
              ),

              Mybutton(
                textie: ".",
                color1: Color.fromARGB(255, 255, 208, 179),
                onpress: () {
                  userinput += ".";
                  setState(() {});
                },
              ),
              Mybutton(
                textie: "=",
                color1: Colors.amber,
                onpress: () {
                  equalPress();
                  setState(() {});
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
