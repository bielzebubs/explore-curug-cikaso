class GalleryItem {
  final String id;
  final String title;
  final String description;
  final String category;
  final String imageUrl;
  final String placeholderColor;

  const GalleryItem({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.imageUrl,
    required this.placeholderColor,
  });
}

enum GalleryCategory {
  semua,
  airTerjun,
  hutan,
  kolam,
  perahu,
}

extension GalleryCategoryExt on GalleryCategory {
  String get label {
    switch (this) {
      case GalleryCategory.semua: return 'Semua';
      case GalleryCategory.airTerjun: return 'Air Terjun';
      case GalleryCategory.hutan: return 'Hutan';
      case GalleryCategory.kolam: return 'Kolam';
      case GalleryCategory.perahu: return 'Perahu';
    }
  }
}
