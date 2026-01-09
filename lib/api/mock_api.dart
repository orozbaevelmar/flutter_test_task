import 'dart:math';
import 'dart:async';

class MockApi {
  static final _rnd = Random();

  /// Simulates image generation.
  ///  - waits 2-3 seconds
  ///  - ~50% throws
  ///  - success returns asset path or URL
  static Future<String> generate(String prompt) async {
    final delayMs = 2000 + _rnd.nextInt(1000); // 2000..2999 ms
    await Future.delayed(Duration(milliseconds: delayMs));

    final fail = _rnd.nextBool(); // ~50%
    if (fail) {
      throw Exception('Generation failed (simulated). Try again.');
    }

    // return asset path (we use local placeholder)
    return 'assets/images/no_image.jpg';
  }
}
