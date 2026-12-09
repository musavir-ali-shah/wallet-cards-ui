import 'dart:async';

import 'package:google_fonts/google_fonts.dart';

/// Tests have no network, so google_fonts must not try to download fonts.
/// Text then falls back to the test font, which is fine for layout checks.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  GoogleFonts.config.allowRuntimeFetching = false;
  await testMain();
}
