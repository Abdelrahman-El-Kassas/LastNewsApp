import 'package:flutter/material.dart';
import 'package:news/models/articalmodel.dart';
import 'package:url_launcher/url_launcher.dart';

class Newsitem extends StatelessWidget {
  const Newsitem({super.key,required this. articleModel});

  final ArticleModel articleModel;
  


  @override
  Widget build(BuildContext context) {
    return
     GestureDetector( onTap:(){launchUrl(Uri.parse(articleModel.urll),mode:LaunchMode.externalApplication);
          },
      
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // محاذاة لليمين/اليسار
          children: [
            // صورة بحواف دائرية
            ClipRRect(
  borderRadius: BorderRadius.circular(12),
  child: articleModel.image != null
      ? Image.network(
          articleModel.image!,
          height: 200,
          width: double.infinity,
          fit: BoxFit.cover,
          // هذا الكود يعمل لو الصورة الرابط بتاعها بايظ، يعرض الصورة المحلية بدلها
          errorBuilder: (context, error, stackTrace) {
            return Image.asset(
              'assets/news/noimage.png',
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            );
          },
        )
      // هذا الكود يعمل لو الـ API مرجعش صورة أصلاً (null)
      : Image.asset(
          'assets/news/noimage.png',
          height: 200,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
),
            
            const SizedBox(height: 12), // مسافة بين الصورة والعنوان
            // العنوان
            Text(
              articleModel.title,
              maxLines: 2, // سطرين كحد أقصى
              overflow: TextOverflow.ellipsis, // وضع ... إذا كان النص طويلاً
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: Colors.black, // تم التعديل: كان شفافاً سابقاً
              ),
            ),

            const SizedBox(height: 8), // مسافة بين العنوان والوصف
            // الوصف
            Text(
              articleModel.subtitle??"  ",
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.grey, fontSize: 19),
            ),
          ],
        ),
      ),
    );
  }
}
