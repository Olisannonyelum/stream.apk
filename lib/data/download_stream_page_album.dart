class DownloadPageAlbum {
  final String file;
  final Content content;
  final String contentInline;
  final String url_to_video;
  final String url_to_download;

  DownloadPageAlbum({
    required this.file,
    required this.content,
    required this.contentInline,
    required this.url_to_video,
    required this.url_to_download,
  });

  factory DownloadPageAlbum.fromjson(Map<String, dynamic> json) {
    return switch (json) {
      {
        "file": String file,
        "content": Map<String, dynamic> content,
        "url_to_video": String url_to_video,
        "contentInline": String contentInline,
        "url_to_download": String url_to_download,
      } =>
        DownloadPageAlbum(
          file: file,
          content: Content.fromjson(content),
          contentInline: contentInline,
          url_to_video: url_to_video,
          url_to_download: url_to_download,
        ),
      _ => throw const FormatException('Failed to load video.'),
    };
  }
}

class Content {
  final String description;

  Content({required this.description});

  factory Content.fromjson(Map<String, dynamic> json) {
    return switch (json) {
      {"description": String Description} => Content(description: Description),
      _ => throw const FormatException('Failed to load video.'),
    };
  }
}
