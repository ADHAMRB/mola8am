import 'package:flutter/material.dart';
import 'package:news_app_2/model/news_model.dart';

import '../screens/news_details.dart'; // Import the NewsDetailPage

class NewsItem extends StatelessWidget {
  final Article article;

  const NewsItem({
    super.key,
    required this.article,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Navigate to NewsDetailPage with the content, publishedAt, and author


      },
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Card(
          shadowColor: Colors.black,
          elevation: 35,
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              children: [
                Image.network(article.image),
                const SizedBox(height: 10),
                Text(
                  article.title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text(article.description),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/*
container
* Coulmn(
* image,
* title,
* description,
*
* )
*
* */
