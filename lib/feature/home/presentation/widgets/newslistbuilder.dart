import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news/core/services/news_service.dart';
import 'package:news/core/widgets/custom_error.dart';
import 'package:news/core/widgets/custom_indicator.dart';
import 'package:news/feature/home/presentation/widgets/newsview.dart'; 
import 'package:news/models/articalmodel.dart';

class NewsListBuilder extends StatefulWidget {
  final String category;
  const NewsListBuilder({super.key, required this.category});

  @override
  State<NewsListBuilder> createState() => _NewsListBuilderState();
}

class _NewsListBuilderState extends State<NewsListBuilder> {
  late Future<List<ArticleModel>> future;

  @override
  void initState() {
    super.initState();
    // هنا لا نحتاج لـ setState لأننا في البداية
    getNewsByCategory(isInit: true);
  }

  // دالة لجلب الأخبار (تقبل معامل عشان نعرف هل ده أول مرة ولا إعادة محاولة)
  void getNewsByCategory({bool isInit = false}) {
    final options = BaseOptions(
      connectTimeout: const Duration(seconds: 4),
      receiveTimeout: const Duration(seconds: 4),
    );

    future = NewsService(Dio(options), category: widget.category).getnews();
    
    // لو دي إعادة محاولة (زرار Try Again)، لازم نعمل setState عشان الشاشة تتحدث
    if (!isInit) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ArticleModel>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return Newsview(articles: snapshot.data!);
        } else if (snapshot.hasError) {
          // ✅ تعديل هام: شيلنا الـ SliverFillRemaining من هنا
          // لأن CustomErrorWidget اللي انت عملتها المرة اللي فاتت
          // أصلاً جواها SliverFillRemaining.
          return CustomErrorWidget(
            errorMessage: 'Oops! There was an error, try later',
            onTryAgain: () => getNewsByCategory(isInit: false),
          );
        } else {
          // هنا بنسيبها لأن CustomIndicator كانت بترجع Center بس
          return const SliverFillRemaining(
            hasScrollBody: false,
            child: CustomIndicator(),
          );
        }
      },
    );
  }
}