import 'package:dartz/dartz.dart';
import 'package:flutter_pokemon_injectable/core/error/failures.dart';

abstract class UseCase<T, P> {
  Future<Either<Failure, T>> call(P params);
}

class NoParams {
  const NoParams();
}
