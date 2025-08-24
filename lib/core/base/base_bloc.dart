import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourism_kg/core/base/base_event.dart';
import 'package:tourism_kg/core/base/base_state.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/core/enum/state_enum.dart';

class BaseBloc<T, P> extends Bloc<BaseEvent, BaseState<T>> {
  BaseBloc(this.useCase) : super(BaseState<T>()) {
    on<GetData<P>>(_onGetData);
  }

  final BaseUseCase<T, P> useCase;

  Future<void> _onGetData(GetData<P> event, Emitter<BaseState<T>> emit) async {
    emit(state.copyWith(status: BaseStatus.loading));
    final result = await useCase(event.params);
    result.fold(
      (failure) => emit(
        state.copyWith(status: BaseStatus.failure, message: failure.message),
      ),
      (data) => emit(state.copyWith(status: BaseStatus.success, data: data)),
    );
  }
}
