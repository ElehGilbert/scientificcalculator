import 'dart:math'; // Import math library for scientific calculations

/// CalculatorLogic class handles all the calculator operations
/// This separates the business logic from the UI (good practice!)
class CalculatorLogic {
  
  // Private variables to store calculator state
  String _display = '0'; // What shows on the calculator display
  String _expression = ''; // The full expression being built
  String _currentNumber = ''; // The number currently being typed
  String _operator = ''; // The current operator (+, -, ×, ÷)
  double _result = 0; // Stores the result of calculations
  bool _shouldResetDisplay = false; // Flag to reset display after calculation

  // Getters - Allow other classes to read these private variables
  String get display => _display;
  String get expression => _expression;

  /// Handles all button inputs from the calculator
  /// This is the main method that processes user input
  void handleInput(String input) {
    // Switch statement checks what button was pressed
    switch (input) {
      case 'C': // Clear button
        _clear();
        break;
      case '⌫': // Backspace/delete button
        _backspace();
        break;
      case '=': // Equals button - calculate result
        _calculateResult();
        break;
      case '+':
      case '-':
      case '×':
      case '÷': // Basic operators
        _handleOperator(input);
        break;
      case 'sin':
      case 'cos':
      case 'tan': // Trigonometric functions
        _handleTrigFunction(input);
        break;
      case '√': // Square root
        _handleSquareRoot();
        break;
      case 'ln': // Natural logarithm
        _handleNaturalLog();
        break;
      case 'log': // Logarithm base 10
        _handleLog();
        break;
      case 'x²': // Square
        _handleSquare();
        break;
      case 'xʸ': // Power
        _handlePower();
        break;
      case 'π': // Pi constant
        _handlePi();
        break;
      case 'e': // Euler's number
        _handleE();
        break;
      case '(':
      case ')': // Parentheses
        _handleParenthesis(input);
        break;
      default: // Numbers and decimal point
        _handleNumber(input);
    }
  }

  /// Clears all calculator data - reset to initial state
  void _clear() {
    _display = '0';
    _expression = '';
    _currentNumber = '';
    _operator = '';
    _result = 0;
    _shouldResetDisplay = false;
  }

  /// Removes the last character from current input
  void _backspace() {
    if (_currentNumber.isNotEmpty) {
      _currentNumber = _currentNumber.substring(0, _currentNumber.length - 1);
      _display = _currentNumber.isEmpty ? '0' : _currentNumber;
    }
  }

  /// Handles number and decimal point input
  void _handleNumber(String number) {
    // If we just calculated a result, start fresh
    if (_shouldResetDisplay) {
      _currentNumber = '';
      _expression = '';
      _shouldResetDisplay = false;
    }

    // Prevent multiple decimal points
    if (number == '.' && _currentNumber.contains('.')) {
      return;
    }

    // Build the current number
    _currentNumber += number;
    _display = _currentNumber;
    _expression += number;
  }

  /// Handles basic arithmetic operators (+, -, ×, ÷)
  void _handleOperator(String op) {
    if (_currentNumber.isEmpty && _expression.isEmpty) return;

    if (_currentNumber.isNotEmpty) {
      _expression += ' $op ';
      _currentNumber = '';
    }
    _operator = op;
  }

  /// Handles trigonometric functions (sin, cos, tan)
  /// Note: These work in radians
  void _handleTrigFunction(String func) {
    if (_currentNumber.isEmpty) return;

    double value = double.tryParse(_currentNumber) ?? 0;
    double result;

    // Calculate based on which trig function
    switch (func) {
      case 'sin':
        result = sin(value); // Sine
        break;
      case 'cos':
        result = cos(value); // Cosine
        break;
      case 'tan':
        result = tan(value); // Tangent
        break;
      default:
        result = 0;
    }

    _display = _formatResult(result);
    _expression = '$func($value) = $_display';
    _currentNumber = _display;
    _shouldResetDisplay = true;
  }

  /// Calculates square root
  void _handleSquareRoot() {
    if (_currentNumber.isEmpty) return;

    double value = double.tryParse(_currentNumber) ?? 0;
    if (value < 0) {
      _display = 'Error'; // Can't take square root of negative number
      return;
    }

    double result = sqrt(value);
    _display = _formatResult(result);
    _expression = '√$value = $_display';
    _currentNumber = _display;
    _shouldResetDisplay = true;
  }

  /// Calculates natural logarithm (base e)
  void _handleNaturalLog() {
    if (_currentNumber.isEmpty) return;

    double value = double.tryParse(_currentNumber) ?? 0;
    if (value <= 0) {
      _display = 'Error'; // ln only works for positive numbers
      return;
    }

    double result = log(value);
    _display = _formatResult(result);
    _expression = 'ln($value) = $_display';
    _currentNumber = _display;
    _shouldResetDisplay = true;
  }

  /// Calculates logarithm base 10
  void _handleLog() {
    if (_currentNumber.isEmpty) return;

    double value = double.tryParse(_currentNumber) ?? 0;
    if (value <= 0) {
      _display = 'Error'; // log only works for positive numbers
      return;
    }

    double result = log(value) / ln10; // Convert natural log to base 10
    _display = _formatResult(result);
    _expression = 'log($value) = $_display';
    _currentNumber = _display;
    _shouldResetDisplay = true;
  }

  /// Calculates square (x²)
  void _handleSquare() {
    if (_currentNumber.isEmpty) return;

    double value = double.tryParse(_currentNumber) ?? 0;
    double result = value * value;
    _display = _formatResult(result);
    _expression = '$value² = $_display';
    _currentNumber = _display;
    _shouldResetDisplay = true;
  }

  /// Prepares for power operation (xʸ)
  void _handlePower() {
    if (_currentNumber.isEmpty) return;
    _expression += '^';
    _currentNumber = '';
  }

  /// Inserts Pi constant (π ≈ 3.14159...)
  void _handlePi() {
    _currentNumber = pi.toString();
    _display = _formatResult(pi);
    _expression += _display;
  }

  /// Inserts Euler's number (e ≈ 2.71828...)
  void _handleE() {
    _currentNumber = e.toString();
    _display = _formatResult(e);
    _expression += _display;
  }

  /// Handles parentheses for grouping operations
  void _handleParenthesis(String paren) {
    _expression += paren;
    if (paren == ')') {
      _currentNumber = '';
    }
  }

  /// Calculates the final result when = is pressed
  void _calculateResult() {
    if (_expression.isEmpty) return;

    try {
      // Parse and evaluate the expression
      double result = _evaluateExpression(_expression);
      _display = _formatResult(result);
      _expression += ' = $_display';
      _currentNumber = _display;
      _shouldResetDisplay = true;
    } catch (e) {
      _display = 'Error';
      _shouldResetDisplay = true;
    }
  }

  /// Evaluates a mathematical expression string
  /// This is a simplified parser - handles basic operations
  double _evaluateExpression(String expr) {
    // Remove spaces
    expr = expr.replaceAll(' ', '');

    // Handle power operations first (^)
    while (expr.contains('^')) {
      RegExp powerRegex = RegExp(r'(\d+\.?\d*)[\^](\d+\.?\d*)');
      Match? match = powerRegex.firstMatch(expr);
      if (match != null) {
        double base = double.parse(match.group(1)!);
        double exponent = double.parse(match.group(2)!);
        double result = pow(base, exponent).toDouble();
        expr = expr.replaceFirst(match.group(0)!, result.toString());
      }
    }

    // Replace calculator symbols with evaluatable operators
    expr = expr.replaceAll('×', '*');
    expr = expr.replaceAll('÷', '/');

    // Try to evaluate the expression
    // Note: This is a simple implementation. For complex expressions,
    // you might want to use a proper expression parser library
    try {
      // Simple evaluation for basic operations
      return _simpleEvaluate(expr);
    } catch (e) {
      return 0;
    }
  }

  /// Simple expression evaluator
  /// Handles addition, subtraction, multiplication, division
  double _simpleEvaluate(String expr) {
    // This is a basic implementation
    // For production, consider using a package like 'math_expressions'
    
    // Remove parentheses for this simple version
    expr = expr.replaceAll('(', '').replaceAll(')', '');
    
    List<double> numbers = [];
    List<String> operators = [];
    String currentNum = '';

    // Parse the expression
    for (int i = 0; i < expr.length; i++) {
      String char = expr[i];
      if (char == '+' || char == '-' || char == '*' || char == '/') {
        if (currentNum.isNotEmpty) {
          numbers.add(double.parse(currentNum));
          currentNum = '';
        }
        operators.add(char);
      } else {
        currentNum += char;
      }
    }
    if (currentNum.isNotEmpty) {
      numbers.add(double.parse(currentNum));
    }

    // Handle multiplication and division first
    for (int i = 0; i < operators.length; i++) {
      if (operators[i] == '*' || operators[i] == '/') {
        double result = operators[i] == '*'
            ? numbers[i] * numbers[i + 1]
            : numbers[i] / numbers[i + 1];
        numbers[i] = result;
        numbers.removeAt(i + 1);
        operators.removeAt(i);
        i--;
      }
    }

    // Handle addition and subtraction
    double result = numbers[0];
    for (int i = 0; i < operators.length; i++) {
      if (operators[i] == '+') {
        result += numbers[i + 1];
      } else if (operators[i] == '-') {
        result -= numbers[i + 1];
      }
    }

    return result;
  }

  /// Formats the result to remove unnecessary decimal places
  /// Makes numbers look cleaner on the display
  String _formatResult(double result) {
    // If the result is a whole number, show it without decimals
    if (result == result.toInt()) {
      return result.toInt().toString();
    }
    // Otherwise, show up to 8 decimal places, removing trailing zeros
    return result.toStringAsFixed(8).replaceAll(RegExp(r'0*$'), '').replaceAll(RegExp(r'\.$'), '');
  }
}
