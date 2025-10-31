import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';

import '../../../../core/database/database_service.dart';
import '../../../../core/services/file_service.dart';
import '../../domain/entities/video.dart';
import '../../domain/entities/video_sort_option.dart';
import '../../domain/repositories/video_repository.dart';

class VideoRepositoryImpl implements VideoRepository {
  final DatabaseService _databaseService;
  final FileService _fileService;

  VideoRepositoryImpl({
    required DatabaseService databaseService,
    required FileService fileService,
  }) : _databaseService = databaseService,
       _fileService = fileService;

  /// Helper method to handle web platform database operations
  Future<T> _handleWebPlatform<T>(T Function() webFallback, Future<T> Function() mobileOperation) async {
    if (kIsWeb) {
      developer.log('Web platform - using fallback operation');
      return webFallback();
    }
    return await mobileOperation();
  }

  @override
  Future<List<Video>> getAllVideos() async {
    return await _handleWebPlatform(
      () => <Video>[], // Web fallback - empty list
      () async {
        try {
          final db = await _databaseService.database;
          final List<Map<String, dynamic>> maps = await db.query(
            'videos',
            orderBy: 'date_added DESC',
          );

          return maps.map((map) => _mapToVideo(map)).toList();
        } catch (e) {
          developer.log('Error getting all videos: $e');
          return [];
        }
      },
    );
  }

  @override
  Future<List<Video>> getVideosByFolder(int folderId) async {
    try {
      final db = await _databaseService.database;
      final List<Map<String, dynamic>> maps = await db.query(
        'videos',
        where: 'folder_id = ?',
        whereArgs: [folderId],
        orderBy: 'date_added DESC',
      );

      return maps.map((map) => _mapToVideo(map)).toList();
    } catch (e) {
      developer.log('Error getting videos by folder: $e');
      return [];
    }
  }

  @override
  Future<List<Video>> getFavoriteVideos() async {
    try {
      final db = await _databaseService.database;
      final List<Map<String, dynamic>> maps = await db.rawQuery('''
        SELECT v.* FROM videos v
        INNER JOIN favorites f ON v.id = f.video_id
        ORDER BY f.added_date DESC
      ''');

      return maps.map((map) => _mapToVideo(map)).toList();
    } catch (e) {
      developer.log('Error getting favorite videos: $e');
      return [];
    }
  }

  @override
  Future<Video?> getVideoById(int id) async {
    try {
      final db = await _databaseService.database;
      final List<Map<String, dynamic>> maps = await db.query(
        'videos',
        where: 'id = ?',
        whereArgs: [id],
      );

      if (maps.isNotEmpty) {
        return _mapToVideo(maps.first);
      }
      return null;
    } catch (e) {
      developer.log('Error getting video by id: $e');
      return null;
    }
  }

  @override
  Future<int> addVideo(Video video) async {
    try {
      final db = await _databaseService.database;
      final id = await db.insert('videos', _videoToMap(video));
      developer.log('Video added with id: $id');
      return id;
    } catch (e) {
      developer.log('Error adding video: $e');
      rethrow;
    }
  }

  @override
  Future<void> updateVideo(Video video) async {
    try {
      final db = await _databaseService.database;
      await db.update(
        'videos',
        _videoToMap(video),
        where: 'id = ?',
        whereArgs: [video.id],
      );
    } catch (e) {
      developer.log('Error updating video: $e');
      rethrow;
    }
  }

  @override
  Future<void> deleteVideo(int id) async {
    try {
      final db = await _databaseService.database;
      
      // Get video info before deletion
      final video = await getVideoById(id);
      if (video != null) {
        // Delete associated files
        await _fileService.deleteFile(video.path);
        if (video.thumbnailPath != null) {
          await _fileService.deleteFile(video.thumbnailPath!);
        }
        if (video.isCompressed && video.compressedSize != null) {
          final compressedPath = await _fileService.getCompressedVideoPath(video.filename);
          await _fileService.deleteFile(compressedPath);
        }
      }

      // Delete from database
      await db.delete('videos', where: 'id = ?', whereArgs: [id]);
      await db.delete('favorites', where: 'video_id = ?', whereArgs: [id]);
    } catch (e) {
      developer.log('Error deleting video: $e');
      rethrow;
    }
  }

  @override
  Future<void> addToFavorites(int videoId) async {
    try {
      final db = await _databaseService.database;
      await db.insert('favorites', {
        'video_id': videoId,
        'added_date': DateTime.now().millisecondsSinceEpoch,
      });
    } catch (e) {
      developer.log('Error adding to favorites: $e');
      rethrow;
    }
  }

  @override
  Future<void> removeFromFavorites(int videoId) async {
    try {
      final db = await _databaseService.database;
      await db.delete('favorites', where: 'video_id = ?', whereArgs: [videoId]);
    } catch (e) {
      developer.log('Error removing from favorites: $e');
      rethrow;
    }
  }

  @override
  Future<bool> isFavorite(int videoId) async {
    try {
      final db = await _databaseService.database;
      final List<Map<String, dynamic>> maps = await db.query(
        'favorites',
        where: 'video_id = ?',
        whereArgs: [videoId],
      );
      return maps.isNotEmpty;
    } catch (e) {
      developer.log('Error checking if favorite: $e');
      return false;
    }
  }

  @override
  Future<void> updateLastWatched(int videoId) async {
    try {
      final db = await _databaseService.database;
      await db.update(
        'videos',
        {'last_watched': DateTime.now().millisecondsSinceEpoch},
        where: 'id = ?',
        whereArgs: [videoId],
      );
    } catch (e) {
      developer.log('Error updating last watched: $e');
      rethrow;
    }
  }

  @override
  Future<List<Video>> searchVideos(String query) async {
    try {
      final db = await _databaseService.database;
      final List<Map<String, dynamic>> maps = await db.query(
        'videos',
        where: 'filename LIKE ?',
        whereArgs: ['%$query%'],
        orderBy: 'date_added DESC',
      );

      return maps.map((map) => _mapToVideo(map)).toList();
    } catch (e) {
      developer.log('Error searching videos: $e');
      return [];
    }
  }

  @override
  Future<List<Video>> getVideosSorted(VideoSortOption sortOption) async {
    try {
      final db = await _databaseService.database;
      String orderBy;
      
      switch (sortOption) {
        case VideoSortOption.dateAddedAsc:
          orderBy = 'date_added ASC';
          break;
        case VideoSortOption.dateAddedDesc:
          orderBy = 'date_added DESC';
          break;
        case VideoSortOption.nameAsc:
          orderBy = 'filename ASC';
          break;
        case VideoSortOption.nameDesc:
          orderBy = 'filename DESC';
          break;
        case VideoSortOption.durationAsc:
          orderBy = 'duration ASC';
          break;
        case VideoSortOption.durationDesc:
          orderBy = 'duration DESC';
          break;
        case VideoSortOption.sizeAsc:
          orderBy = 'original_size ASC';
          break;
        case VideoSortOption.sizeDesc:
          orderBy = 'original_size DESC';
          break;
      }

      final List<Map<String, dynamic>> maps = await db.query(
        'videos',
        orderBy: orderBy,
      );

      return maps.map((map) => _mapToVideo(map)).toList();
    } catch (e) {
      developer.log('Error getting sorted videos: $e');
      return [];
    }
  }

  Video _mapToVideo(Map<String, dynamic> map) {
    return Video(
      id: map['id'],
      filename: map['filename'],
      path: map['path'],
      duration: map['duration'],
      thumbnailPath: map['thumbnail_path'],
      dateAdded: DateTime.fromMillisecondsSinceEpoch(map['date_added']),
      lastWatched: map['last_watched'] != null 
          ? DateTime.fromMillisecondsSinceEpoch(map['last_watched'])
          : null,
      folderId: map['folder_id'],
      isCompressed: map['is_compressed'] == 1,
      originalSize: map['original_size'],
      compressedSize: map['compressed_size'],
      compressionQuality: map['compression_quality'],
    );
  }

  Map<String, dynamic> _videoToMap(Video video) {
    return {
      'id': video.id,
      'filename': video.filename,
      'path': video.path,
      'duration': video.duration,
      'thumbnail_path': video.thumbnailPath,
      'date_added': video.dateAdded.millisecondsSinceEpoch,
      'last_watched': video.lastWatched?.millisecondsSinceEpoch,
      'folder_id': video.folderId,
      'is_compressed': video.isCompressed ? 1 : 0,
      'original_size': video.originalSize,
      'compressed_size': video.compressedSize,
      'compression_quality': video.compressionQuality,
    };
  }
}

