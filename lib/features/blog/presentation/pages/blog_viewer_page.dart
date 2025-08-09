import 'package:blog_app/core/theme/app_palette.dart';
import 'package:blog_app/core/utils/format_date.dart';
import 'package:blog_app/features/blog/domain/entities/blog.dart';
import 'package:flutter/material.dart';
import 'package:blog_app/features/blog/presentation/pages/author_blogs_page.dart'; // import doğru olduğundan emin ol

class BlogViewerPage extends StatelessWidget {
  static MaterialPageRoute route(Blog blog) =>
      MaterialPageRoute(builder: (context) => BlogViewerPage(blog: blog));
  final Blog blog;
  const BlogViewerPage({super.key, required this.blog});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Scrollbar(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  blog.title,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                GestureDetector(
                  onTap: () {
                    final String displayAuthorName =
                        blog.posterName ?? 'Bilinmeyen Yazar';

                    // Navigator.push yerine Navigator.pushReplacement kullanıyoruz.
                    // Bu, mevcut BlogViewerPage'i yığından kaldırır ve yerine AuthorBlogsPage'i koyar.
                    Navigator.pushReplacement(
                      // <<< BURAYI DEĞİŞTİRDİK
                      context,
                      AuthorBlogsPage.route(
                        authorId: blog.posterId,
                        authorName: displayAuthorName,
                      ),
                    );
                  },
                  child: Text(
                    'By ${blog.posterName}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: AppPallete.gradient2,
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  '${formatDateBydMMMYYYY(blog.updatedAt)} .',
                  style: TextStyle(
                    color: AppPallete.greyColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  blog.content,
                  style: const TextStyle(fontSize: 16, height: 2),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
