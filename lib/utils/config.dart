// import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:logger/logger.dart';

class AppConfig {
  static late String apiBaseUrl;
  // static late bool useMock;
  static late Logger logger;
  
  static Future<void> initialize() async {
    // const baseUrl = 'https://schapp.shop/api';
    // apiBaseUrl = 'http://103.180.237.46:8000/api';
    apiBaseUrl = 'https://schapp.shop/api';
    
    logger = Logger(
      level: _getLogLevel('info'),
      printer: PrettyPrinter(
        methodCount: 2,
        errorMethodCount: 8,
        lineLength: 120,
        colors: true,
        printEmojis: true,
        printTime: true,
      ),
    );
  }


  
  static Level _getLogLevel(String level) {
    switch (level.toLowerCase()) {
      case 'debug':
        return Level.debug;
      case 'info':
        return Level.info;
      case 'warning':
        return Level.warning;
      case 'error':
        return Level.error;
      default:
        return Level.info;
    }
  }
}
