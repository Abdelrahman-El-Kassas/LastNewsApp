import 'package:flutter/material.dart';
import 'package:news/core/services/custom_body.dart';
import 'package:news/core/widgets/categoryitem.dart';

class Categoryview extends StatelessWidget {
  const Categoryview({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: categoriesList.length,
        itemBuilder: (context, index) {
          return CategoryItem(
            image: categoriesList[index].image,
            name: categoriesList[index].name,
          );
        },
      ),
    );
  }
}