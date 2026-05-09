import 'package:flutter/material.dart';
import 'package:login_page/contents.dart';

class PageContentWidget extends StatelessWidget {
  final Contents content;
  const PageContentWidget({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        // mainAxisAlignment: .center,
        spacing: 20,
        children: [
          Image.asset(content.imgUrl),
          Text(content.title, style: Theme.of(context).textTheme.titleLarge),
          Text(
            content.subTitle,
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: .center,
          ),
        ],
      ),
    );
  }
}
