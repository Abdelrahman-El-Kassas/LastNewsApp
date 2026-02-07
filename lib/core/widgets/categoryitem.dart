// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:news/feature/home/presentation/home.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({super.key, required this.image, required this.name});

  final String image;
  final String name;

  @override
  Widget build(BuildContext context) {
    // استخدمنا Stack لتركيب الصورة وفوقها الطبقة الشفافة والنص
   return GestureDetector(
    onTap: () {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) {
            // نمرر الاسم محولاً لحروف صغيرة (شرط الـ API)
            return Pagesofcategory(category: name.toLowerCase());
          },
        ),
      );},
      child: Container(
        margin: const EdgeInsets.only(right: 16), // مسافة جانبية بين العناصر
        width: 170, // عرض الكارت
        height: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          image: DecorationImage(
            image: AssetImage(image),
            fit: BoxFit.cover, // الصورة تغطي المساحة بالكامل
          ),
        ),
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            // ✅ الحل السحري: طبقة سوداء شفافة بنسبة 40%
            color: Colors.black.withOpacity(0.4), 
          ),
          child: Text(
            name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22, // كبرنا الخط قليلاً
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2, // مسافة بين الحروف لشكل أجمل
              // ✅ إضافة ظل للنص لضمان قراءته حتى لو كانت الصورة معقدة
              shadows: [
                Shadow(
                  offset: Offset(2, 2),
                  blurRadius: 4.0,
                  color: Colors.black,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}