import 'package:flutter/material.dart';
import 'package:news/core/widgets/newsitem.dart';
import 'package:news/models/articalmodel.dart';

class Newsview extends StatelessWidget {
  final List<ArticleModel> articles;

  // 1. التصحيح الأول: استخدام 'this.articles' بدلاً من تعريف متغير جديد
  // 2. إضافة 'const' لأن الكلاس لا يتغير (Stateless)
  const Newsview({super.key, required this.articles});

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        // 3. التصحيح الثالث: دالة البناء (Builder) تأتي أولاً كـ parameter أساسي
        (context, index) {
          return Newsitem(articleModel: articles[index]);
        },
        // ثم نحدد عدد العناصر
        childCount: articles.length,
      ),
    );
  }
}