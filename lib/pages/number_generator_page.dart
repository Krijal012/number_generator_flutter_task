import 'dart:math';
import 'package:material_ui/material_ui.dart';
import 'package:number_generator/widgets/button_widget.dart';

class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() => _NumberGeneratorPageState();
}

class _NumberGeneratorPageState extends State<NumberGeneratorPage> {

  // number variables
  final Random random = Random();

  int firstNumber = 0;
  int secondNumber = 0;

  // score variables
  int correct = 0;
  int incorrect = 0;

  // attempt variable
  int attempts = 0;

  @override
  void initState(){
    super.initState();
    generateNumber();
  }
  void generateNumber(){
    firstNumber = random.nextInt(100) + 1;
    secondNumber = random.nextInt(100) + 1;
  }

  void checkAnswer(int selectedNumber){
    setState(() {
      if(firstNumber == secondNumber){
        print("Draw");
      } else if(firstNumber > secondNumber){
        if(selectedNumber == firstNumber){
          correct++;
        } else {
          incorrect++;
        }
      } else {
        if(selectedNumber == secondNumber){
          correct++;
        } else {
          incorrect++;
        }
      }

      attempts++;

      if(attempts < 10){
        generateNumber();
      }
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff0F172A),
      appBar: AppBar(

        foregroundColor: Colors.white,
        title: const Text(
          "Number Generator",
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold
          ),
          ),

        centerTitle: true,
        backgroundColor: Color(0xff0F172A),
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(20),

            child: Column(

              children: [

                Row(
                  mainAxisAlignment: .center,

                  children: [

                    SizedBox(
                      width: 120,
                      height: 100,

                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF312E81),
                          foregroundColor: Colors.white,
                          elevation: 10,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),

                        onPressed: (){checkAnswer(firstNumber);},
                        child: Text(
                          "$firstNumber",
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold
                          ),
                          ),
                        ),
                    ),

                    SizedBox(width: 30),

                    SizedBox(
                      width: 120,
                      height: 100,

                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF312E81),
                          foregroundColor: Colors.white,
                          elevation: 10,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: (){checkAnswer(secondNumber);},

                        child: Text(
                          "$secondNumber",
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold
                          ),
                          ),
                        ),
                    ),
                  ],
                ),

                SizedBox(height: 40),

                Text(
                  "Result",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold
                  ),
                ),

                SizedBox(height: 40),

                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    color: Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(15)
                  ),

                  child: Column(
                    children: [
                    Text(
                    "Correct: $correct",
                    style: TextStyle(
                      color: Colors.green,
                      fontSize: 22,
                      fontWeight: FontWeight.bold
                    ),
                  ),

                  SizedBox(height: 15),

                    Text(
                    "Incorrect: $incorrect",
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 22,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                  ],
                  ),
                ),

                SizedBox(height: 25),

                Text(
                  "Your result will appear",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.bold
                  ),
                  ),

                  SizedBox(height: 30),

                  ButtonWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}