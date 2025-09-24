import 'package:flutter/material.dart';
import 'package:on_news/models/news_response.dart';

class NewsCardItem extends StatelessWidget {
  NewsCardItem(this.article);
  Articles article = Articles();
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20)),
                child: Image.network(
                  article.urlToImage ?? "",
                  fit: BoxFit.fill,
                  height: 230,
                ),
              ),
              Text(article.source?.id ?? "",style: Theme.of(context)
                  .textTheme
                  .displaySmall
              ),
              Text(article.title ?? "",
                style: Theme.of(context)
                    .textTheme
                    .displayMedium
                    )
            ],
          ),
        ),
      ),
    );
  }
}
