
import 'dart:math';
import 'package:material_ui/material_ui.dart';
import 'package:number_generator/widgets/button_widget.dart';

class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() =>
      _NumberGeneratorPageState();
}

class _NumberGeneratorPageState extends State<NumberGeneratorPage> {

  // Number variables
  final Random random = Random();

  int firstNumber = 0;
  int secondNumber = 0;

  // Score variables
  int correct = 0;
  int incorrect = 0;

  // Attempt variable
  int attempts = 0;

  // Game variables
  bool gameOver = false;
  String resultMessage = "";

  @override
  void initState() {
    super.initState();
    generateNumbers();
  }

  // Generate random numbers
  void generateNumbers() {
    firstNumber = random.nextInt(100) + 1;
    secondNumber = random.nextInt(100) + 1;
  }

  // Check selected number
  void checkAnswer(int selectedNumber) {

    if (gameOver) return;

    setState(() {

      // Compare numbers
      if (firstNumber != secondNumber) {

        if (firstNumber > secondNumber) {

          if (selectedNumber == firstNumber) {
            correct++;
          } else {
            incorrect++;
          }

        } else {

          if (selectedNumber == secondNumber) {
            correct++;
          } else {
            incorrect++;
          }

        }
      }

      // Count attempts
      attempts++;

      // Check result after 10 attempts
      if (attempts >= 10) {

        if (correct > incorrect) {
          gameOver = true;
          resultMessage = "You Won!";
        }

        else if (incorrect > correct) {
          gameOver = true;
          resultMessage = "You Lose!";
        }

        else {
          resultMessage = "";
        }
      }

      // Generate new numbers if game is not over
      if (!gameOver) {
        generateNumbers();
      }

    });
  }

  // Reset game
  void resetGame() {

    setState(() {

      correct = 0;
      incorrect = 0;
      attempts = 0;

      gameOver = false;
      resultMessage = "";

      generateNumbers();

    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Color(0xff0F172A),

      appBar: AppBar(
        foregroundColor: Colors.white,
        title: const Text(
          "Number Generator",
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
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

                // Number buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    SizedBox(
                      width: 120,
                      height: 100,

                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF312E81),
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: Color(0xFF312E81),
                          disabledForegroundColor: Colors.white,
                          elevation: 10,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),

                        onPressed: gameOver
                            ? null
                            : () {
                                checkAnswer(firstNumber);
                              },

                        child: Text(
                          "$firstNumber",
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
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
                          disabledBackgroundColor: Color(0xFF312E81),
                          disabledForegroundColor: Colors.white,
                          elevation: 10,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),

                        onPressed: gameOver
                            ? null
                            : () {
                                checkAnswer(secondNumber);
                              },

                        child: Text(
                          "$secondNumber",
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                  ],
                ),

                // Show result section only after 10 attempts
                if (attempts >= 10) ...[

                  SizedBox(height: 40),

                  // Result heading
                  Text(
                    "Result",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 40),

                  // Score container
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(20),

                    decoration: BoxDecoration(
                      color: Color(0xFF1E293B),
                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: Column(
                      children: [

                        Text(
                          "Correct: $correct",
                          style: TextStyle(
                            color: Colors.green,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 15),

                        Text(
                          "Incorrect: $incorrect",
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                      ],
                    ),
                  ),

                  SizedBox(height: 25),

                  // Final result message
                  Text(
                    resultMessage,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 30),

                  // Reset button
                  ButtonWidget(
                    onPressed: resetGame,
                  ),

                ],

              ],
            ),
          ),
        ),
      ),
    );
  }
}
