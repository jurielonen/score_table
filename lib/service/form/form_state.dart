import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'form_state.freezed.dart';

@freezed
class SubmitFormState with _$SubmitFormState {
  const SubmitFormState._();
  const factory SubmitFormState.initial() = SubmitFormStateInitial;
  const factory SubmitFormState.loading() = SubmitFormStateLoading;
  const factory SubmitFormState.success() = SubmitFormStateSuccess;
  const factory SubmitFormState.error(Object error, StackTrace stackTrace) =
      SubmitFormStateError;

  static Future<SubmitFormState> guard<T>(Future<T> Function() future) async {
    try {
      await future();
      return SubmitFormState.success();
    } catch (err, stack) {
      return SubmitFormState.error(err, stack);
    }
  }

  bool get isError => this is SubmitFormStateError;
  bool get isLoading => this is SubmitFormStateLoading;
  bool get isSuccess => this is SubmitFormStateSuccess;
}

typedef ControllerNotifier = AutoDisposeNotifier<SubmitFormState>;

typedef NotificationFormController
    = AutoDisposeNotifierProvider<ControllerNotifier, SubmitFormState>;

mixin SubmitFormController<T> on AutoDisposeNotifier<SubmitFormState> {
  Future<void> post(T data);

  Future<void> submitForm(T data) async {
    state = SubmitFormState.loading();
    state = await SubmitFormState.guard(() async {
      await post(data);
    });
  }
}
