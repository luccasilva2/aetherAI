import 'package:flutter/widgets.dart';

import 'app.dart';
import 'src/core/config/env.dart';
import 'src/core/services/supabase_bootstrap.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Env.load();
  await SupabaseBootstrap.initialize();

  runApp(const AetherApp());
}
