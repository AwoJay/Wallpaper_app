/// Model class for Pexels API image response
class PexelsImage {
  final int id;
  final String photographer;
  final String photographerUrl;
  final String original;
  final String large;
  final String medium;
  final String small;
  final String portrait;
  final String landscape;
  final String tiny;

  PexelsImage({
    required this.id,
    required this.photographer,
    required this.photographerUrl,
    required this.original,
    required this.large,
    required this.medium,
    required this.small,
    required this.portrait,
    required this.landscape,
    required this.tiny,
  });

  factory PexelsImage.fromJson(Map<String, dynamic> json) {
    final src = json['src'] as Map<String, dynamic>;
    return PexelsImage(
      id: json['id'] as int,
      photographer: json['photographer'] as String,
      photographerUrl: json['photographer_url'] as String,
      original: src['original'] as String,
      large: src['large'] as String,
      medium: src['medium'] as String,
      small: src['small'] as String,
      portrait: src['portrait'] as String,
      landscape: src['landscape'] as String,
      tiny: src['tiny'] as String,
    );
  }
}

/// Model class for Pexels API search response
class PexelsResponse {
  final int totalResults;
  final int page;
  final int perPage;
  final List<PexelsImage> photos;
  final String? nextPage;

  PexelsResponse({
    required this.totalResults,
    required this.page,
    required this.perPage,
    required this.photos,
    this.nextPage,
  });

  factory PexelsResponse.fromJson(Map<String, dynamic> json) {
    final photosList = json['photos'] as List<dynamic>;
    return PexelsResponse(
      totalResults: json['total_results'] as int,
      page: json['page'] as int,
      perPage: json['per_page'] as int,
      photos: photosList
          .map((photo) => PexelsImage.fromJson(photo as Map<String, dynamic>))
          .toList(),
      nextPage: json['next_page'] as String?,
    );
  }
}


