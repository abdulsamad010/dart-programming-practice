void main() {
  Logger l1 = Logger();
  Logger l2 = Logger();

  l1.logInfo("Info message");
  l1.logWarning("Warning message");
  l1.logError("Error message");

  print(l2.getLogs());

  print(l1 == l2);
}

class Logger {
  static final singlton = Logger._internal();

  List<String> _t = [];

  factory Logger() {
    return singlton;
  }

  Logger._internal();

  List<String> getLogs() {
    return _t;
  }

  void clearLogs() {
    _t.clear();
  }

  void logInfo(String message) {
    _t.add("${DateTime.now()} INFO: $message");
    print("INFO: $message");
  }

  void logWarning(String message) {
    _t.add("${DateTime.now()} WARNING: $message");
    print("WARNING: $message");
  }

  void logError(String message) {
    _t.add("${DateTime.now()} ERROR: $message");
    print("ERROR: $message");
  }
}
