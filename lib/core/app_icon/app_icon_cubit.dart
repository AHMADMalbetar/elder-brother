import 'package:flutter_bloc/flutter_bloc.dart';

import 'app_icon_option.dart';

class AppIconState {
  const AppIconState({
    required this.selected,
    this.supported = false,
    this.loading = true,
    this.changing = false,
    this.failed = false,
  });

  factory AppIconState.initial() =>
      const AppIconState(selected: AppIconCatalog.defaultIcon);

  final AppIconOption selected;
  final bool supported;
  final bool loading;
  final bool changing;
  final bool failed;

  AppIconState copyWith({
    AppIconOption? selected,
    bool? supported,
    bool? loading,
    bool? changing,
    bool? failed,
  }) {
    return AppIconState(
      selected: selected ?? this.selected,
      supported: supported ?? this.supported,
      loading: loading ?? this.loading,
      changing: changing ?? this.changing,
      failed: failed ?? this.failed,
    );
  }
}

class AppIconCubit extends Cubit<AppIconState> {
  AppIconCubit(this._service) : super(AppIconState.initial());

  final AppIconService _service;

  Future<void> load() async {
    final supported = await _service.isSupported();
    final selected = await _service.loadCurrent();
    if (isClosed) return;
    emit(
      state.copyWith(supported: supported, selected: selected, loading: false),
    );
  }

  Future<bool> select(AppIconOption option) async {
    if (state.changing) return false;
    if (option.id == state.selected.id) return true;
    emit(state.copyWith(changing: true, failed: false));
    final applied = await _service.setIcon(option);
    if (isClosed) return applied;
    emit(
      state.copyWith(
        selected: applied ? option : state.selected,
        changing: false,
        failed: !applied,
      ),
    );
    return applied;
  }
}
