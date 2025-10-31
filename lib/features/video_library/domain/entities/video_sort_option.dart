enum VideoSortOption {
  nameAsc,
  nameDesc,
  dateAddedAsc,
  dateAddedDesc,
  durationAsc,
  durationDesc,
  sizeAsc,
  sizeDesc,
}

extension VideoSortOptionExtension on VideoSortOption {
  String get displayName {
    switch (this) {
      case VideoSortOption.nameAsc:
        return 'Name (A-Z)';
      case VideoSortOption.nameDesc:
        return 'Name (Z-A)';
      case VideoSortOption.dateAddedAsc:
        return 'Date Added (Oldest)';
      case VideoSortOption.dateAddedDesc:
        return 'Date Added (Newest)';
      case VideoSortOption.durationAsc:
        return 'Duration (Shortest)';
      case VideoSortOption.durationDesc:
        return 'Duration (Longest)';
      case VideoSortOption.sizeAsc:
        return 'Size (Smallest)';
      case VideoSortOption.sizeDesc:
        return 'Size (Largest)';
    }
  }
}
