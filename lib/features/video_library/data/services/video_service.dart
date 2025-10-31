import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_thumbnail/video_thumbnail.dart';
import 'dart:developer' as developer;

import '../../domain/entities/video.dart';
import '../../../../core/services/file_service.dart';

class VideoService {
  final FileService _fileService;

  VideoService({required FileService fileService}) : _fileService = fileService;

  Future<Video?> pickAndAddVideo() async {
    try {
      // Pick video file
      final result = await FilePicker.platform.pickFiles(
        type: FileType.video,
        allowMultiple: false,
      );

      if (result == null || result.files.isEmpty) {
        return null;
      }

      final file = result.files.first;
      if (file.path == null) {
        throw Exception('File path is null');
      }

      final sourceFile = File(file.path!);
      final filename = file.name;
      
      // Generate destination path
      final destinationPath = await _fileService.getVideoPath(filename);
      
      // Copy file to app directory
      await _fileService.copyFile(sourceFile.path, destinationPath);
      
      // Get file size
      final fileSize = await sourceFile.length();
      
      // Generate thumbnail
      final thumbnailPath = await _generateThumbnail(destinationPath, filename);
      
      // Create video entity
      final video = Video(
        id: 0, // Will be set by database
        filename: filename,
        path: destinationPath,
        duration: await _getVideoDuration(destinationPath),
        thumbnailPath: thumbnailPath,
        dateAdded: DateTime.now(),
        originalSize: fileSize,
      );

      developer.log('Video picked and prepared: ${video.filename}');
      return video;
      
    } catch (e) {
      developer.log('Error picking video: $e');
      rethrow;
    }
  }

  Future<String?> _generateThumbnail(String videoPath, String filename) async {
    try {
      final thumbnailPath = await VideoThumbnail.thumbnailFile(
        video: videoPath,
        thumbnailPath: (await getTemporaryDirectory()).path,
        imageFormat: ImageFormat.JPEG,
        maxWidth: 300,
        quality: 75,
      );

      if (thumbnailPath != null) {
        // Move thumbnail to app directory
        final finalThumbnailPath = await _fileService.getThumbnailPath(filename);
        await _fileService.copyFile(thumbnailPath, finalThumbnailPath);
        
        // Clean up temporary file
        await File(thumbnailPath).delete();
        
        return finalThumbnailPath;
      }
      
      return null;
    } catch (e) {
      developer.log('Error generating thumbnail: $e');
      return null;
    }
  }

  Future<int> _getVideoDuration(String videoPath) async {
    try {
      // This is a simplified implementation
      // In a real app, you might want to use a more robust video metadata library
      final file = File(videoPath);
      if (await file.exists()) {
        // For now, return a placeholder duration
        // You could use ffmpeg_kit_flutter to get actual duration
        return 0; // Placeholder
      }
      return 0;
    } catch (e) {
      developer.log('Error getting video duration: $e');
      return 0;
    }
  }

  Future<void> deleteVideoFile(String path) async {
    try {
      await _fileService.deleteFile(path);
      developer.log('Video file deleted: $path');
    } catch (e) {
      developer.log('Error deleting video file: $e');
      rethrow;
    }
  }

  Future<bool> videoFileExists(String path) async {
    return await _fileService.fileExists(path);
  }
}
