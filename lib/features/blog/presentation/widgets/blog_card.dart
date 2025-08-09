import 'package:blog_app/core/common/widgets/cubits/theme/theme_cubit.dart';
import 'package:blog_app/core/theme/app_palette.dart';
import 'package:blog_app/features/blog/domain/entities/blog.dart';
import 'package:blog_app/features/blog/presentation/pages/blog_viewer_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BlogCard extends StatelessWidget {
  final Blog blog;
  const BlogCard({super.key, required this.blog});

  @override
  Widget build(BuildContext context) {
    // Tema modunu izliyoruz. Tema değiştiğinde bu widget yeniden çizilir.
    final themeMode = context.watch<ThemeCubit>().state;
    final isDarkMode = themeMode == ThemeMode.dark;

    // Tema moduna göre renkleri belirliyoruz
    final cardColor = isDarkMode
        ? AppPallete.blogCardColor
        : const Color.fromARGB(255, 203, 203, 203);
    final textColor = isDarkMode
        ? AppPallete.whiteColor
        : AppPallete.lightTextColor;
    final borderColor = isDarkMode
        ? AppPallete.greyColor
        : AppPallete.lightBorderColor;

    final usernameColor = isDarkMode ? AppPallete.greyColor : Colors.black54;

    return GestureDetector(
      onTap: () {
        Navigator.push(context, BlogViewerPage.route(blog));
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8).copyWith(bottom: 8),
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: borderColor, width: 1.0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // <<< BURASI YENİLENDİ: By username ve chip'i yan yana getiriyoruz
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // By username (sol üst)
                Text(
                  'By ${blog.posterName}',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: usernameColor,
                  ),
                ),

                // TOPIC CHIP'İ (sağ üst)
                if (blog.topics.isNotEmpty) // Eğer topics doluysa göster
                  Chip(
                    label: Text(
                      blog.topics,
                      style: TextStyle(fontSize: 12, color: textColor),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 2,
                      vertical: 1,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: BorderSide(color: textColor, width: 0.8),
                    ),
                  ),
              ],
            ),

            const SizedBox(
              height: 1,
            ), // Username/Chip ile başlık arasına boşluk
            // Blog Başlığı
            Text(
              blog.title,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),

            // Başlık ile metin arasına yeni bir çizgi
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Divider(color: borderColor, thickness: 0.5),
            ),

            // Metinden 2 satırlık kısım
            Text(
              blog.content,
              style: TextStyle(fontSize: 14, color: textColor),
              maxLines: 5,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
