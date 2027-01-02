import 'package:flutter/services.dart';

class TermuxBridge {
  static const MethodChannel _channel = MethodChannel('cyberlearn/termux');

  static Future<bool> isInstalled() async {
    try {
      return await _channel.invokeMethod<bool>('isTermuxInstalled') ?? false;
    } on PlatformException {
      return false;
    }
  }

  static Future<bool> hasRunPermission() async {
    try {
      return await _channel.invokeMethod<bool>('hasRunPermission') ?? false;
    } on PlatformException {
      return false;
    }
  }

  static Future<bool> requestRunPermission() async {
    try {
      return await _channel.invokeMethod<bool>('requestRunPermission') ?? false;
    } on PlatformException {
      return false;
    }
  }

  static Future<bool> openTermux() async {
    try {
      return await _channel.invokeMethod<bool>('openTermux') ?? false;
    } on PlatformException {
      return false;
    }
  }

  static Future<Map<String, dynamic>> runTool({
    required String tool,
    String target = '',
  }) async {
    try {
      final result = await _channel.invokeMapMethod<String, dynamic>(
        'runTool',
        {'tool': tool, 'target': target},
      );
      return result ?? {'ok': false, 'message': 'لم تصل استجابة من Termux.'};
    } on PlatformException catch (e) {
      return {'ok': false, 'message': e.message ?? 'تعذر الاتصال بواجهة Termux.'};
    }
  }
}
