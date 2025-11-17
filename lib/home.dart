

import 'package:flutter/material.dart';
import 'calculator_logic.dart'; // Import our calculator logic file

/// Home widget - This is the main screen of our calculator app
/// StatefulWidget is used because we need to manage state (display values, calculations)
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

/// The state class that holds all the logic and UI for the Home widget
class _HomeState extends State<Home> {
  // Instance of our calculator logic class
  final CalculatorLogic _calculator = CalculatorLogic();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Scaffold provides the basic structure: app bar, body, etc.
      backgroundColor: Colors.black,
      appBar: AppBar(
        // AppBar is the top bar of the app
        title: const Text('Scientific Calculator'),
        backgroundColor: Colors.white,
        titleTextStyle: const TextStyle(
          color: Colors.black,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
      ),
      body: Column(
        // Column arranges widgets vertically
        children: [
          // Display area for the calculator
          Expanded(
            // Expanded makes the widget take available space
            flex: 2, // Takes 2 parts of available space
            child: Container(
              padding: const EdgeInsets.all(20),
              alignment: Alignment.bottomRight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // Shows the expression being typed
                  Text(
                    _calculator.expression,
                    style: const TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.right,
                  ),
                  const SizedBox(height: 10),
                  // Shows the result
                  Text(
                    _calculator.display,
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.right,
                  ),
                ],
              ),
            ),
          ),
          // Button area
          Expanded(
            flex: 5, // Takes 5 parts of available space
            child: Container(
              padding: const EdgeInsets.all(10),
              child: Column(
                children: [
                  // Row 1: Scientific functions
                  _buildButtonRow(['sin', 'cos', 'tan', '√', 'π']),
                  // Row 2: More scientific functions
                  _buildButtonRow(['ln', 'log', 'x²', 'xʸ', 'e']),
                  // Row 3: Numbers and operators
                  _buildButtonRow(['7', '8', '9', '÷', 'C']),
                  // Row 4: Numbers and operators
                  _buildButtonRow(['4', '5', '6', '×', '(']),
                  // Row 5: Numbers and operators
                  _buildButtonRow(['1', '2', '3', '-', ')']),
                  // Row 6: Numbers and operators
                  _buildButtonRow(['0', '.', '=', '+', '⌫']),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Helper method to build a row of buttons
  /// Takes a list of button labels and creates a row
  Widget _buildButtonRow(List<String> buttons) {
    return Expanded(
      child: Row(
        // Row arranges widgets horizontally
        children: buttons.map((label) => _buildButton(label)).toList(),
      ),
    );
  }

  /// Builds individual calculator button
  /// Each button is styled and has an onPressed handler
  Widget _buildButton(String label) {
    // Determine button color based on type
    Color buttonColor = _getButtonColor(label);
    Color textColor = _getTextColor(label);

    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(4),
        child: ElevatedButton(
          // ElevatedButton is a Material Design raised button
          onPressed: () => _onButtonPressed(label),
          style: ElevatedButton.styleFrom(
            backgroundColor: buttonColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.all(20),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }

  /// Determines button color based on button type
  Color _getButtonColor(String label) {
    // Operators get orange color
    if (['+', '-', '×', '÷', '='].contains(label)) {
      return Colors.orange;
    }
    // Clear and delete get red color
    else if (['C', '⌫'].contains(label)) {
      return Colors.red[700]!;
    }
    // Scientific functions get blue color
    else if ([
      'sin',
      'cos',
      'tan',
      '√',
      'ln',
      'log',
      'x²',
      'xʸ',
      'π',
      'e',
      '(',
      ')'
    ].contains(label)) {
      return Colors.blue[700]!;
    }
    // Numbers and decimal get grey color
    else {
      return Colors.grey[800]!;
    }
  }

  /// Determines text color for button
  Color _getTextColor(String label) {
    return Colors.white;
  }

  /// Handles button press events
  /// Updates the calculator state when buttons are pressed
  void _onButtonPressed(String label) {
    setState(() {
      // setState tells Flutter to rebuild the widget with new state
      _calculator.handleInput(label);
    });
  }
}