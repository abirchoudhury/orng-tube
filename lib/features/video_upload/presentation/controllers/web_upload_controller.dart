import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'web_upload_controller.freezed.dart';

final webUploadControllerProvider = StateNotifierProvider<WebUploadController, WebUploadState>((ref) {
  return WebUploadController();
});

@freezed
abstract class WebUploadState with _$WebUploadState {
  const factory WebUploadState({
    @Default(false) bool isServerRunning,
    @Default(8080) int serverPort,
    @Default('') String serverUrl,
    @Default('') String errorMessage,
    @Default(false) bool isLoading,
  }) = _WebUploadState;
}

class WebUploadController extends StateNotifier<WebUploadState> {
  WebUploadController() : super(const WebUploadState());

  void setServerRunning(bool isRunning) {
    state = state.copyWith(isServerRunning: isRunning);
  }

  void setServerPort(int port) {
    state = state.copyWith(serverPort: port);
  }

  void setServerUrl(String url) {
    state = state.copyWith(serverUrl: url);
  }

  void setError(String error) {
    state = state.copyWith(errorMessage: error);
  }

  void clearError() {
    state = state.copyWith(errorMessage: '');
  }

  void setLoading(bool loading) {
    state = state.copyWith(isLoading: loading);
  }

  void reset() {
    state = const WebUploadState();
  }
}
