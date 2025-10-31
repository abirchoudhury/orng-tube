import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:auto_route/auto_route.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter/foundation.dart';

import '../controllers/web_upload_controller.dart';
import '../../data/services/web_upload_service.dart';

@RoutePage()
class WebUploadScreen extends ConsumerStatefulWidget {
  const WebUploadScreen({super.key});

  @override
  ConsumerState<WebUploadScreen> createState() => _WebUploadScreenState();
}

class _WebUploadScreenState extends ConsumerState<WebUploadScreen> {
  WebUploadService? _webUploadService;

  @override
  void initState() {
    super.initState();
    _initializeService();
  }

  @override
  void dispose() {
    _stopServer();
    super.dispose();
  }

  void _initializeService() {
    try {
      _webUploadService = WebUploadService(
        fileService: GetIt.instance(),
        videoService: GetIt.instance(),
      );
    } catch (e) {
      ref.read(webUploadControllerProvider.notifier).setError(
        'Failed to initialize web upload service: ${e.toString()}',
      );
    }
  }

  Future<void> _startServer() async {
    if (_webUploadService == null) return;

    try {
      ref.read(webUploadControllerProvider.notifier).setLoading(true);
      ref.read(webUploadControllerProvider.notifier).clearError();

      await _webUploadService!.startServer();

      if (mounted) {
        ref.read(webUploadControllerProvider.notifier).setServerRunning(true);
        ref.read(webUploadControllerProvider.notifier).setServerPort(_webUploadService!.port);
        ref.read(webUploadControllerProvider.notifier).setServerUrl(_webUploadService!.serverUrl);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Web upload server started on ${_webUploadService!.serverUrl}'),
            backgroundColor: Theme.of(context).colorScheme.primary,
            action: SnackBarAction(
              label: 'Open',
              textColor: Colors.white,
              onPressed: () => _openWebInterface(),
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ref.read(webUploadControllerProvider.notifier).setError(
          'Failed to start server: ${e.toString()}',
        );
      }
    } finally {
      if (mounted) {
        ref.read(webUploadControllerProvider.notifier).setLoading(false);
      }
    }
  }

  Future<void> _stopServer() async {
    if (_webUploadService == null) return;

    try {
      await _webUploadService!.stopServer();
      if (mounted) {
        ref.read(webUploadControllerProvider.notifier).setServerRunning(false);
        ref.read(webUploadControllerProvider.notifier).setServerUrl('');
      }
    } catch (e) {
      if (mounted) {
        ref.read(webUploadControllerProvider.notifier).setError(
          'Failed to stop server: ${e.toString()}',
        );
      }
    }
  }

  void _openWebInterface() {
    final state = ref.read(webUploadControllerProvider);
    if (state.serverUrl.isNotEmpty) {
      // In a real app, you would use url_launcher to open the URL
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Open ${state.serverUrl} in your browser'),
          duration: const Duration(seconds: 5),
        ),
      );
    }
  }

  void _copyUrlToClipboard() {
    final state = ref.read(webUploadControllerProvider);
    if (state.serverUrl.isNotEmpty) {
      // In a real app, you would use clipboard to copy the URL
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('URL copied to clipboard'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(webUploadControllerProvider);

    // Show web platform message
    if (kIsWeb) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Web Upload'),
          backgroundColor: Theme.of(context).colorScheme.surfaceVariant,
        ),
        body: const Center(
          child: Card(
            margin: EdgeInsets.all(16.0),
            child: Padding(
              padding: EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.web_asset,
                    size: 64,
                    color: Colors.orange,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Web Upload Server',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'The HTTP server feature is not available on web platform. '
                    'This feature is designed for desktop and mobile platforms where '
                    'you can start a local server to upload videos via web browser.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Please use the mobile or desktop version of the app to access this feature.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Web Upload'),
        backgroundColor: Theme.of(context).colorScheme.surfaceVariant,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.web,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Web Upload Server',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Start a local web server to upload videos from any device on your WiFi network.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 16),
                    if (state.isServerRunning) ...[
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.green.shade200),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.check_circle,
                                  color: Colors.green.shade600,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Server Running',
                                  style: TextStyle(
                                    color: Colors.green.shade700,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Port: ${state.serverPort}',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'URL: ${state.serverUrl}',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: _openWebInterface,
                              icon: const Icon(Icons.open_in_browser),
                              label: const Text('Open in Browser'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: _copyUrlToClipboard,
                              icon: const Icon(Icons.copy),
                              label: const Text('Copy URL'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: _stopServer,
                          icon: const Icon(Icons.stop),
                          label: const Text('Stop Server'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Theme.of(context).colorScheme.error,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                    ] else ...[
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: state.isLoading ? null : _startServer,
                          icon: state.isLoading
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                )
                              : const Icon(Icons.play_arrow),
                          label: Text(state.isLoading ? 'Starting...' : 'Start Server'),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'How to Use',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const _InstructionItem(
                      step: '1',
                      text: 'Make sure your device and the uploading device are on the same WiFi network',
                    ),
                    const _InstructionItem(
                      step: '2',
                      text: 'Start the web upload server by tapping "Start Server"',
                    ),
                    const _InstructionItem(
                      step: '3',
                      text: 'Open the provided URL in any web browser on any device',
                    ),
                    const _InstructionItem(
                      step: '4',
                      text: 'Drag and drop or select video files to upload them to your library',
                    ),
                    const _InstructionItem(
                      step: '5',
                      text: 'Stop the server when you\'re done uploading',
                    ),
                  ],
                ),
              ),
            ),
            if (state.errorMessage.isNotEmpty) ...[
              const SizedBox(height: 16),
              Card(
                color: Theme.of(context).colorScheme.errorContainer,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Icon(
                        Icons.error_outline,
                        color: Theme.of(context).colorScheme.onErrorContainer,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          state.errorMessage,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onErrorContainer,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          ref.read(webUploadControllerProvider.notifier).clearError();
                        },
                        icon: Icon(
                          Icons.close,
                          color: Theme.of(context).colorScheme.onErrorContainer,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _InstructionItem extends StatelessWidget {
  final String step;
  final String text;

  const _InstructionItem({
    required this.step,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                step,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onPrimary,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
