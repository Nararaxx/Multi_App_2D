class BannerItem {
  final String imgUrl;
  final String link;

  BannerItem({required this.imgUrl, required this.link});

  factory BannerItem.fromJson(Map<String, dynamic> json) =>
      BannerItem(imgUrl: json['imgUrl'] ?? "", link: json['link'] ?? "");

  Map<String, dynamic> toJson() => {'imgUrl': imgUrl, 'link': link};
}

class BannerModel {
  final String content;
  final List<BannerItem> banners;

  BannerModel({required this.content, required this.banners});

  Map<String, dynamic> toJson() => {
    'content': content,
    'banners': banners.map((banner) => banner.toJson()).toList(),
  };

  factory BannerModel.fromJson(Map<String, dynamic> json) {
    return BannerModel(
      content: json['content'] ?? "",
      banners:
          (json['banners'] as List?)
              ?.map((x) => BannerItem.fromJson(x))
              .toList() ??
          [],
    );
  }
}
