import 'package:flutter/material.dart';
import 'package:news/core/services/custom_body.dart';

class Pagesofcategory extends StatelessWidget {

  final String category;
  
  const Pagesofcategory({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
       leading: Navigator.canPop(context) 
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
              )
            : null,
        title: Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'Last ',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: 'News',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 255, 51, 0),
                  letterSpacing: 1.0,
                ),
              ),
            ],
          ),
        ),
      ),
      
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: EveryCategorypage(category: category),
      ),
    );
  }
}