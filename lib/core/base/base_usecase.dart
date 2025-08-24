import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/error/failure.dart';

abstract class BaseUseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

class NoParams extends Equatable {
  @override
  List<Object?> get props => [];
}
