import 'package:equatable/equatable.dart';

abstract class BaseEvent extends Equatable {
  const BaseEvent();
}

class GetData<P> extends BaseEvent {
  const GetData(this.params);
  final P params;

  @override
  List<Object?> get props => [];
}
