import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:principal_edusync/global/root.dart';

import 'utils/config.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // GoogleFonts.config.allowRuntimeFetching = false;

  // Initialize configuration
  await AppConfig.initialize();
  
  runApp(
    const ProviderScope(
      child: RootApp(),
    ),
  );
}
