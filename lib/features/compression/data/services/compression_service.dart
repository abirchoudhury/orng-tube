import 'dart:developer' as developer;
import 'package:ffmpeg_kit_min_gpl/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_min_gpl/return_code.dart';

import '../../../video_library/domain/entities/video.dart';
import '../../../../core/services/file_service.dart';

class CompressionService {
  final FileService _fileService;
  bool _isCompressing = false;

  CompressionService({required FileService fileService}) : _fileService = fileService;

  bool get isCompressing => _isCompressing;

  Future<void> compressVideo({
    required Video video,
    required CompressionQuality quality,
    required Function(double progress) onProgress,
    required Function(String error) onError,
    required Function() onComplete,
  }) async {
    if (_isCompressing) {
      onError('Another compression is already in progress');
      return;
    }

    _isCompressing = true;

    try {
      final inputPath = video.path;
      final outputPath = await _fileService.getCompressedVideoPath(video.filename);
      
      // Build FFmpeg command based on quality preset
      final command = _buildCompressionCommand(inputPath, outputPath, quality);
      
      developer.log('Starting compression with command: $command');

      await FFmpegKit.executeAsync(
        command,
        (session) async {
          final returnCode = await session.getReturnCode();
          
          if (ReturnCode.isSuccess(returnCode)) {
            developer.log('Compression completed successfully');
            onComplete();
          } else {
            final logs = await session.getLogs();
            final errorMessage = logs.map((log) => log.getMessage()).join('\n');
            developer.log('Compression failed: $errorMessage');
            onError('Compression failed: $errorMessage');
          }
        },
        (log) {
          // Parse progress from FFmpeg logs
          final message = log.getMessage();
          if (message.contains('time=')) {
            final progress = _parseProgress(message, video.duration);
            if (progress != null) {
              onProgress(progress);
            }
          }
        },
      );
    } catch (e) {
      developer.log('Compression error: $e');
      onError('Compression failed: ${e.toString()}');
    } finally {
      _isCompressing = false;
    }
  }

  String _buildCompressionCommand(String inputPath, String outputPath, CompressionQuality quality) {
    String resolution;
    String bitrate;
    
    switch (quality) {
      case CompressionQuality.high:
        resolution = '1280x720';
        bitrate = '2000k';
        break;
      case CompressionQuality.medium:
        resolution = '854x480';
        bitrate = '1000k';
        break;
      case CompressionQuality.low:
        resolution = '640x360';
        bitrate = '500k';
        break;
    }

    return '-i "$inputPath" -vf "scale=$resolution" -c:v libx264 -b:v $bitrate -c:a aac -b:a 128k -preset fast "$outputPath"';
  }

  double? _parseProgress(String logMessage, int totalDuration) {
    try {
      // Extract time from FFmpeg log (format: time=00:01:23.45)
      final timeMatch = RegExp(r'time=(\d{2}):(\d{2}):(\d{2})\.(\d{2})').firstMatch(logMessage);
      if (timeMatch != null) {
        final hours = int.parse(timeMatch.group(1)!);
        final minutes = int.parse(timeMatch.group(2)!);
        final seconds = int.parse(timeMatch.group(3)!);
        final centiseconds = int.parse(timeMatch.group(4)!);
        
        final currentTimeMs = (hours * 3600 + minutes * 60 + seconds) * 1000 + centiseconds * 10;
        final progress = currentTimeMs / (totalDuration * 1000);
        
        return progress.clamp(0.0, 1.0);
      }
    } catch (e) {
      developer.log('Error parsing progress: $e');
    }
    return null;
  }

  Future<void> cancelCompression() async {
    if (_isCompressing) {
      await FFmpegKit.cancel();
      _isCompressing = false;
    }
  }

  Future<int> getCompressedFileSize(String filePath) async {
    return await _fileService.getFileSize(filePath);
  }

  Future<bool> isCompressedFileExists(String filePath) async {
    return await _fileService.fileExists(filePath);
  }
}
