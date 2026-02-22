class Article {
  String title;
  String description;
  String url;
  String image;
  Article(
      {required this.title,
      required this.description,
      required this.url,
      required this.image});
}

class NewsModel {
  List<Article> news;

  NewsModel({required this.news});

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    List tempList = json["articles"].map<Article>((article) {
      return Article(
          title: article["title"] ?? "",
          description: article["description"] ?? "",
          url: article["url"] ?? "",
          image: article["urlToImage"] ?? "");
    });

    return NewsModel(news: json["articles"]);
  }
}
