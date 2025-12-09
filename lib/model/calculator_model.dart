class CalculatorModel {
  double firstNum = 0;
  double secondNum = 0;
  String operation = '';

  double calculate() {
    switch (operation) {
      case '+':
        return firstNum + secondNum;
      case '-':
        return firstNum - secondNum;
      case '*':
        return firstNum * secondNum;
      case '/':
        return secondNum == 0 ? 0 : firstNum / secondNum;
      default:
        return 0;
    }
  }
}
