import 'package:equatable/equatable.dart';
import 'package:tourism_kg/core/enum/state_enum.dart';

class BaseState<T> extends Equatable {
  const BaseState({this.status = BaseStatus.initial, this.data, this.message});

  final BaseStatus status;
  final T? data;
  final String? message;

  BaseState<T> copyWith({BaseStatus? status, T? data, String? message}) {
    return BaseState(
      status: status ?? this.status,
      data: data ?? this.data,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, data, message];
}
