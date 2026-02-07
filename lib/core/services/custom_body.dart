import 'package:flutter/material.dart';
import 'package:news/core/widgets/categoryitem.dart';
import 'package:news/feature/home/presentation/widgets/categoriesview.dart';
import 'package:news/feature/home/presentation/widgets/newslistbuilder.dart';

const List<CategoryItem> categoriesList = [
  CategoryItem(image: 'assets/category/sports1.jpeg', name: 'Sports'),
  CategoryItem(image: 'assets/category/economy.jpg', name: 'Business'),
  CategoryItem(image: 'assets/category/tarfeh.jpg', name: 'Entertainment'),
  CategoryItem(image: 'assets/category/health.avif', name: 'Health'),
  CategoryItem(image: 'assets/category/science.avif', name: 'Science'),
  CategoryItem(image: 'assets/category/general.avif', name: 'General'),
];

class EveryCategorypage extends StatelessWidget {
  final String category;
  const EveryCategorypage({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
   return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
       const SliverToBoxAdapter(child: Categoryview()),
       const SliverToBoxAdapter(child: SizedBox(height: 16)),

        NewsListBuilder(category: category),
      ],
    );
  }
}
