import 'package:flutter/material.dart';
import 'core/di/injection.dart';
import 'app/pokemon_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const PokemonApp());
}
