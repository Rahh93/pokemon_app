import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_pokemon_injectable/core/error/failures.dart';
import 'package:flutter_pokemon_injectable/features/presentation/pokemons/pages/pokemons_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_pokemon_injectable/features/presentation/pokemons/bloc/pokemons_page_bloc.dart';
import '../helpers/pump_app.dart';

class MockPokemonsPageBloc extends MockBloc<PokemonsPageEvent, PokemonsPageState> implements PokemonsPageBloc {}

class FakePokemonsPageEvent extends Fake implements PokemonsPageEvent {}

class FakePokemonsPageState extends Fake implements PokemonsPageState {}

void main() {
  setUpAll(() {
    registerFallbackValue(FakePokemonsPageEvent());
    registerFallbackValue(FakePokemonsPageState());
  });

  late MockPokemonsPageBloc mockBloc;

  setUp(() {
    mockBloc = MockPokemonsPageBloc();
  });

  tearDown(() async {
    await mockBloc.close();
  });

  testWidgets('shows error text on error state', (tester) async {
    whenListen(
      mockBloc,
      Stream<PokemonsPageState>.fromIterable([
        const PokemonsPageState.loading(),
        const PokemonsPageState.error(Failure.unknown()),
      ]),
      initialState: const PokemonsPageState.initial(),
    );
    when(() => mockBloc.state).thenReturn(const PokemonsPageState.initial());

    await tester.pumpWidget(
      pumpApp(
        BlocProvider<PokemonsPageBloc>.value(
          value: mockBloc,
          child: const PokemonsPage(),
        ),
      ),
    );

    await tester.pump();
    await tester.pump();

    expect(find.textContaining('Error:'), findsOneWidget);
  });
}
