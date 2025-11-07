import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_pokemon_injectable/core/error/failures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_pokemon_injectable/features/presentation/pokemon_details/bloc/pokemon_details_bloc.dart';
import 'package:flutter_pokemon_injectable/features/presentation/pokemon_details/pages/pokemon_details_page.dart';

import '../helpers/pump_app.dart';

class MockPokemonDetailsBloc extends MockBloc<PokemonDetailsEvent, PokemonDetailsState> implements PokemonDetailsBloc {}

class FakeDetailsEvent extends Fake implements PokemonDetailsEvent {}

class FakeDetailsState extends Fake implements PokemonDetailsState {}

void main() {
  setUpAll(() {
    registerFallbackValue(FakeDetailsEvent());
    registerFallbackValue(FakeDetailsState());
  });

  late MockPokemonDetailsBloc mockBloc;

  setUp(() {
    mockBloc = MockPokemonDetailsBloc();
  });

  tearDown(() async {
    await mockBloc.close();
  });

  testWidgets('shows error with Try again', (tester) async {
    whenListen(
      mockBloc,
      Stream<PokemonDetailsState>.fromIterable(const [
        PokemonDetailsState.loading(),
        PokemonDetailsState.error(Failure.server('500')),
      ]),
      initialState: const PokemonDetailsState.initial(),
    );
    when(() => mockBloc.state).thenReturn(const PokemonDetailsState.initial());

    await tester.pumpWidget(
      pumpApp(
        BlocProvider<PokemonDetailsBloc>.value(
          value: mockBloc,
          child: const PokemonDetailsPage(name: 'mewtwo'),
        ),
      ),
    );

    await tester.pump();
    await tester.pump();

    expect(find.text('Try again'), findsOneWidget);
    expect(find.textContaining('500'), findsOneWidget);
  });
}
