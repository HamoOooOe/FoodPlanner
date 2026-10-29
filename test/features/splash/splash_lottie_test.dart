import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:lottie/lottie.dart';

void main() {
  test('splash.json is a valid Lottie of 2-3 seconds', () async {
    final bytes = await File('assets/lottie/splash.json').readAsBytes();
    final composition = await LottieComposition.fromBytes(bytes);
    expect(composition.duration.inMilliseconds, inInclusiveRange(2000, 3000));
  });
}
