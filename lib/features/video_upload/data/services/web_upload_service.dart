import 'dart:io';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart';
import 'package:shelf_router/shelf_router.dart';
import 'dart:developer' as developer;

import '../../../../core/services/file_service.dart';
import '../../../video_library/domain/entities/video.dart';
import '../../../video_library/data/services/video_service.dart';

class WebUploadService {
  final FileService _fileService;
  HttpServer? _server;
  int _port = 8080;

  WebUploadService({
    required FileService fileService,
    required VideoService videoService,
  }) : _fileService = fileService;

  Future<void> startServer() async {
    if (kIsWeb) {
      developer.log('Web platform detected - HTTP server not supported');
      throw UnsupportedError('HTTP server is not supported on web platform');
    }
    
    if (_server != null) {
      developer.log('Web upload server is already running');
      return;
    }

    final router = Router();

    // Serve the upload page
    router.get('/', (Request request) {
      return Response.ok(_getUploadPage(), headers: {
        'Content-Type': 'text/html',
      });
    });

    // Handle file uploads
    router.post('/upload', (Request request) async {
      try {
        final contentType = request.headers['content-type'] ?? '';
        
        if (!contentType.startsWith('multipart/form-data')) {
          return Response.badRequest(body: 'Invalid content type');
        }

        final boundary = _extractBoundary(contentType);
        if (boundary == null) {
          return Response.badRequest(body: 'No boundary found');
        }

        final body = await request.readAsString();
        final parts = _parseMultipartData(body, boundary);
        
        File? videoFile;
        String? filename;

        for (final part in parts) {
          if (part['name'] == 'video' && part['data'] != null) {
            videoFile = part['data'] as File;
            filename = part['filename'];
            break;
          }
        }

        if (videoFile == null || filename == null) {
          return Response.badRequest(body: 'No video file provided');
        }

        // Validate file type
        if (!_isValidVideoFile(filename)) {
          return Response.badRequest(body: 'Invalid video file type');
        }

        // Save the uploaded file
        final destinationPath = await _fileService.getVideoPath(filename);
        await _fileService.copyFile(videoFile.path, destinationPath);

        // Generate thumbnail and get video info
        final thumbnailPath = await _generateThumbnail(destinationPath, filename);
        final fileSize = await videoFile.length();
        final duration = await _getVideoDuration(destinationPath);

        // Create video entity
        final video = Video(
          id: 0, // Will be set by database
          filename: filename,
          path: destinationPath,
          duration: duration,
          thumbnailPath: thumbnailPath,
          dateAdded: DateTime.now(),
          originalSize: fileSize,
        );

        return Response.ok(jsonEncode({
          'success': true,
          'message': 'Video uploaded successfully',
          'video': {
            'filename': video.filename,
            'size': video.originalSize,
            'duration': video.duration,
          }
        }), headers: {
          'Content-Type': 'application/json',
        });

      } catch (e) {
        developer.log('Upload error: $e');
        return Response.internalServerError(
          body: jsonEncode({
            'success': false,
            'message': 'Upload failed: ${e.toString()}',
          }),
          headers: {'Content-Type': 'application/json'},
        );
      }
    });

    // Get server status
    router.get('/status', (Request request) {
      return Response.ok(jsonEncode({
        'status': 'running',
        'port': _port,
        'timestamp': DateTime.now().toIso8601String(),
      }), headers: {
        'Content-Type': 'application/json',
      });
    });

    try {
      _server = await serve(router, InternetAddress.anyIPv4, _port);
      developer.log('Web upload server started on port $_port');
    } catch (e) {
      developer.log('Failed to start web upload server: $e');
      // Try next port
      _port++;
      if (_port < 8090) {
        await startServer();
      } else {
        rethrow;
      }
    }
  }

  Future<void> stopServer() async {
    if (_server != null) {
      await _server!.close();
      _server = null;
      developer.log('Web upload server stopped');
    }
  }

  bool get isRunning => _server != null;
  int get port => _port;
  String get serverUrl => 'http://${_getLocalIP()}:$port';

  String _getLocalIP() {
    // For now, return localhost - in a real implementation you would use async NetworkInterface.list()
    return 'localhost';
  }

  String _getUploadPage() {
    return '''
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>YouTube Clone - Video Upload</title>
    <style>
        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
            max-width: 600px;
            margin: 0 auto;
            padding: 20px;
            background-color: #f5f5f5;
        }
        .container {
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        h1 {
            color: #1976d2;
            text-align: center;
            margin-bottom: 30px;
        }
        .upload-area {
            border: 2px dashed #1976d2;
            border-radius: 8px;
            padding: 40px;
            text-align: center;
            margin-bottom: 20px;
            transition: all 0.3s ease;
        }
        .upload-area:hover {
            background-color: #f0f8ff;
        }
        .upload-area.dragover {
            background-color: #e3f2fd;
            border-color: #1565c0;
        }
        input[type="file"] {
            display: none;
        }
        .upload-btn {
            background-color: #1976d2;
            color: white;
            padding: 12px 24px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
            margin: 10px;
        }
        .upload-btn:hover {
            background-color: #1565c0;
        }
        .upload-btn:disabled {
            background-color: #ccc;
            cursor: not-allowed;
        }
        .progress {
            width: 100%;
            height: 20px;
            background-color: #e0e0e0;
            border-radius: 10px;
            overflow: hidden;
            margin: 20px 0;
            display: none;
        }
        .progress-bar {
            height: 100%;
            background-color: #1976d2;
            width: 0%;
            transition: width 0.3s ease;
        }
        .status {
            margin-top: 20px;
            padding: 15px;
            border-radius: 6px;
            display: none;
        }
        .status.success {
            background-color: #e8f5e8;
            color: #2e7d32;
            border: 1px solid #c8e6c9;
        }
        .status.error {
            background-color: #ffebee;
            color: #c62828;
            border: 1px solid #ffcdd2;
        }
        .file-info {
            margin-top: 15px;
            padding: 10px;
            background-color: #f5f5f5;
            border-radius: 6px;
            display: none;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>📱 YouTube Clone</h1>
        <h2>Video Upload</h2>
        
        <div class="upload-area" id="uploadArea">
            <p>📁 Drag and drop your video file here</p>
            <p>or</p>
            <button class="upload-btn" onclick="document.getElementById('fileInput').click()">
                Choose Video File
            </button>
            <input type="file" id="fileInput" accept="video/*" onchange="handleFileSelect(event)">
        </div>
        
        <div class="file-info" id="fileInfo">
            <p><strong>Selected File:</strong> <span id="fileName"></span></p>
            <p><strong>Size:</strong> <span id="fileSize"></span></p>
        </div>
        
        <div class="progress" id="progress">
            <div class="progress-bar" id="progressBar"></div>
        </div>
        
        <button class="upload-btn" id="uploadBtn" onclick="uploadFile()" disabled>
            Upload Video
        </button>
        
        <div class="status" id="status"></div>
    </div>

    <script>
        let selectedFile = null;
        
        const uploadArea = document.getElementById('uploadArea');
        const fileInput = document.getElementById('fileInput');
        const fileInfo = document.getElementById('fileInfo');
        const fileName = document.getElementById('fileName');
        const fileSize = document.getElementById('fileSize');
        const uploadBtn = document.getElementById('uploadBtn');
        const progress = document.getElementById('progress');
        const progressBar = document.getElementById('progressBar');
        const status = document.getElementById('status');
        
        // Drag and drop functionality
        uploadArea.addEventListener('dragover', (e) => {
            e.preventDefault();
            uploadArea.classList.add('dragover');
        });
        
        uploadArea.addEventListener('dragleave', () => {
            uploadArea.classList.remove('dragover');
        });
        
        uploadArea.addEventListener('drop', (e) => {
            e.preventDefault();
            uploadArea.classList.remove('dragover');
            
            const files = e.dataTransfer.files;
            if (files.length > 0) {
                handleFile(files[0]);
            }
        });
        
        function handleFileSelect(event) {
            const file = event.target.files[0];
            if (file) {
                handleFile(file);
            }
        }
        
        function handleFile(file) {
            if (!file.type.startsWith('video/')) {
                showStatus('Please select a valid video file', 'error');
                return;
            }
            
            selectedFile = file;
            fileName.textContent = file.name;
            fileSize.textContent = formatFileSize(file.size);
            fileInfo.style.display = 'block';
            uploadBtn.disabled = false;
        }
        
        function formatFileSize(bytes) {
            if (bytes === 0) return '0 Bytes';
            const k = 1024;
            const sizes = ['Bytes', 'KB', 'MB', 'GB'];
            const i = Math.floor(Math.log(bytes) / Math.log(k));
            return parseFloat((bytes / Math.pow(k, i)).toFixed(2)) + ' ' + sizes[i];
        }
        
        async function uploadFile() {
            if (!selectedFile) return;
            
            uploadBtn.disabled = true;
            progress.style.display = 'block';
            hideStatus();
            
            const formData = new FormData();
            formData.append('video', selectedFile);
            
            try {
                const response = await fetch('/upload', {
                    method: 'POST',
                    body: formData,
                });
                
                const result = await response.json();
                
                if (result.success) {
                    showStatus('Video uploaded successfully!', 'success');
                    progressBar.style.width = '100%';
                    resetForm();
                } else {
                    showStatus('Upload failed: ' + result.message, 'error');
                }
            } catch (error) {
                showStatus('Upload failed: ' + error.message, 'error');
            } finally {
                uploadBtn.disabled = false;
            }
        }
        
        function showStatus(message, type) {
            status.textContent = message;
            status.className = 'status ' + type;
            status.style.display = 'block';
        }
        
        function hideStatus() {
            status.style.display = 'none';
        }
        
        function resetForm() {
            selectedFile = null;
            fileInput.value = '';
            fileInfo.style.display = 'none';
            progress.style.display = 'none';
            progressBar.style.width = '0%';
            uploadBtn.disabled = true;
        }
    </script>
</body>
</html>
    ''';
  }

  String? _extractBoundary(String contentType) {
    final boundaryMatch = RegExp(r'boundary=([^;]+)').firstMatch(contentType);
    return boundaryMatch?.group(1);
  }

  List<Map<String, dynamic>> _parseMultipartData(String body, String boundary) {
    final parts = <Map<String, dynamic>>[];
    final boundaryPattern = '--$boundary';
    final sections = body.split(boundaryPattern);
    
    for (final section in sections) {
      if (section.trim().isEmpty || section.trim() == '--') continue;
      
      final headerEndIndex = section.indexOf('\r\n\r\n');
      if (headerEndIndex == -1) continue;
      
      final headers = section.substring(0, headerEndIndex);
      final data = section.substring(headerEndIndex + 4);
      
      final contentDispositionMatch = RegExp(r'Content-Disposition: form-data; name="([^"]+)"(?:; filename="([^"]+)")?')
          .firstMatch(headers);
      
      if (contentDispositionMatch != null) {
        final name = contentDispositionMatch.group(1);
        final filename = contentDispositionMatch.group(2);
        
        parts.add({
          'name': name,
          'filename': filename,
          'data': filename != null ? File.fromRawPath(utf8.encode(data)) : data,
        });
      }
    }
    
    return parts;
  }

  bool _isValidVideoFile(String filename) {
    final extension = filename.toLowerCase().split('.').last;
    return ['mp4', 'avi', 'mov', 'mkv', 'wmv', 'flv', 'webm', 'm4v'].contains(extension);
  }

  Future<String?> _generateThumbnail(String videoPath, String filename) async {
    try {
      // For now, return null - thumbnail generation would require video_thumbnail package
      // In a real implementation, you would use VideoThumbnail.thumbnailFile here
      return null;
    } catch (e) {
      developer.log('Error generating thumbnail: $e');
      return null;
    }
  }

  Future<int> _getVideoDuration(String videoPath) async {
    try {
      // For now, return 0 - duration detection would require ffmpeg_kit_flutter
      // In a real implementation, you would use FFmpegKit to get video duration
      return 0;
    } catch (e) {
      developer.log('Error getting video duration: $e');
      return 0;
    }
  }
}
