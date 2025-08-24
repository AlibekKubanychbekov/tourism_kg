import 'package:equatable/equatable.dart';

class TokenEntity extends Equatable {
  const TokenEntity({required this.access, required this.refresh});
  final String access;
  final String refresh;

  @override
  List<Object?> get props => [access, refresh];
}
