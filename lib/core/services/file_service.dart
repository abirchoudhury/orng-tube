import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:developer' as developer;

class FileService {
  static const String _videosDirectoryName = 'videos';
  static const String _thumbnailsDirectoryName = 'thumbnails';
  static const String _compressedDirectoryName = 'compressed';

  Directory? _videosDirectory;
  Directory? _thumbnailsDirectory;
  Directory? _compressedDirectory;

  Future<void> initialize() async {
    await _requestPermissions();
    await _createDirectories();
  }

  Future<void> _requestPermissions() async {
    if (Platform.isAndroid) {
      final storagePermission = await Permission.storage.request();
      if (!storagePermission.isGranted) {
        throw Exception('Storage permission denied');
      }
    }
  }

  Future<void> _createDirectories() async {
    final appDir = await getApplicationDocumentsDirectory();
    
    _videosDirectory = Directory('${appDir.path}/$_videosDirectoryName');
    _thumbnailsDirectory = Directory('${appDir.path}/$_thumbnailsDirectoryName');
    _compressedDirectory = Directory('${appDir.path}/$_compressedDirectoryName');

    await _videosDirectory!.create(recursive: true);
    await _thumbnailsDirectory!.create(recursive: true);
    await _compressedDirectory!.create(recursive: true);

    developer.log('File directories created successfully');
  }

  Directory get videosDirectory {
    if (_videosDirectory == null) {
      throw Exception('FileService not initialized');
    }
    return _videosDirectory!;
  }

  Directory get thumbnailsDirectory {
    if (_thumbnailsDirectory == null) {
      throw Exception('FileService not initialized');
    }
    return _thumbnailsDirectory!;
  }

  Directory get compressedDirectory {
    if (_compressedDirectory == null) {
      throw Exception('FileService not initialized');
    }
    return _compressedDirectory!;
  }

  Future<String> getVideoPath(String filename) async {
    return '${videosDirectory.path}/$filename';
  }

  Future<String> getThumbnailPath(String videoId) async {
    return '${thumbnailsDirectory.path}/${videoId}_thumb.jpg';
  }

  Future<String> getCompressedVideoPath(String filename) async {
    return '${compressedDirectory.path}/compressed_$filename';
  }

  Future<bool> fileExists(String path) async {
    return await File(path).exists();
  }

  Future<int> getFileSize(String path) async {
    final file = File(path);
    if (await file.exists()) {
      return await file.length();
    }
    return 0;
  }

  Future<void> deleteFile(String path) async {
    final file = File(path);
    if (await file.exists()) {
      await file.delete();
    }
  }

  Future<List<FileSystemEntity>> getVideoFiles() async {
    return videosDirectory.listSync()
        .where((entity) => entity is File && _isVideoFile(entity.path))
        .toList();
  }

  bool _isVideoFile(String path) {
    final extension = path.toLowerCase().split('.').last;
    return ['mp4', 'avi', 'mov', 'mkv', 'wmv', 'flv', 'webm'].contains(extension);
  }

  Future<void> copyFile(String sourcePath, String destinationPath) async {
    final sourceFile = File(sourcePath);
    final destinationFile = File(destinationPath);
    
    await sourceFile.copy(destinationFile.path);
  }

  Future<void> moveFile(String sourcePath, String destinationPath) async {
    final sourceFile = File(sourcePath);
    final destinationFile = File(destinationPath);
    
    await sourceFile.rename(destinationFile.path);
  }
}
