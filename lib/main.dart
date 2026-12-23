import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  double size = 0;
  String inputvalue = "";
  String calculatedvalue = "";
  String operator = "";

  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size.width / 5;
    return MaterialApp(
      home: Scaffold(
        backgroundColor: const Color.fromARGB(236, 29, 28, 28),
        body: ListView(
          children: [
            Container(
              alignment: Alignment.bottomRight,
              child: Text(
                inputvalue,
                style: TextStyle(fontSize: 100, color: Colors.white),
              ),
            ),
            Column(
              children: [
                Row(
                  children: [
                    calcButton("7", Colors.white38),
                    calcButton("8", Colors.white38),
                    calcButton("9", Colors.white38),
                    calcButton("/", Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    calcButton("4", Colors.white38),
                    calcButton("5", Colors.white38),
                    calcButton("6", Colors.white38),
                    calcButton("*", Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    calcButton("1", Colors.white38),
                    calcButton("2", Colors.white38),
                    calcButton("3", Colors.white38),
                    calcButton("-", Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    calcButton("0", Colors.white38),
                    calcButton(".", Colors.white38),
                    calcButton("=", Colors.white38),
                    calcButton("+", Colors.orange),
                  ],
                ),
              ],
            ),
            calcButton("clear", const Color.fromARGB(255, 195, 111, 111)),
          ],
        ),
      ),
    );
  }

  Widget calcButton(String text, Color bgcolor) {
    return InkWell(
      splashColor: Colors.red,

      onTap: () {
        if (text == "clear") {
          setState(() {
            inputvalue = "";
            calculatedvalue = "";
            operator = "";
          });
        } else if (text == "+" || text == "-" || text == "*" || text == "/") {
          setState(() {
            calculatedvalue = inputvalue;
            inputvalue = "";

            operator = text;
          });
        } else if (text == "=") {
          setState(() {
            double calc = double.parse(calculatedvalue);
            double input = double.parse(inputvalue);

            if (operator == "+") {
              inputvalue = (calc + input).toString();
            } else if (operator == "-") {
              inputvalue = (calc - input).toString();
            } else if (operator == "*") {
              inputvalue = (calc * input).toString();
            } else if (operator == "/") {
              inputvalue = (calc / input).toString();
            }
          });
        } else {
          setState(() {
            inputvalue = inputvalue + text;
          });
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: bgcolor,
          borderRadius: BorderRadius.circular(100),
        ),
        margin: EdgeInsets.all(10),
        height: size,
        width: size,
        alignment: Alignment.center,
        child: Text(text, style: TextStyle(color: Colors.white, fontSize: 30)),
      ),
    );
  }
}
