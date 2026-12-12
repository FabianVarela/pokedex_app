import 'package:pokedex_app/app/app.dart';
import 'package:pokedex_app/bootstrap.dart';

Future<void> main() async {
  await bootstrap(() => const App());
}
