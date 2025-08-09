import 'package:blog_app/core/common/widgets/loader.dart';
import 'package:blog_app/core/utils/show_snackbar.dart';
import 'package:blog_app/features/blog/presentation/bloc/blog_bloc.dart';
import 'package:blog_app/features/blog/presentation/widgets/blog_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:blog_app/core/theme/app_palette.dart';
import 'package:blog_app/features/blog/presentation/pages/blog_page.dart';

class AuthorBlogsPage extends StatefulWidget {
  static const String routeName = '/author_blogs_page';

  static MaterialPageRoute route({
    required String authorId,
    required String authorName,
  }) => MaterialPageRoute(
    settings: RouteSettings(
      name: routeName,
      arguments: {'authorId': authorId, 'authorName': authorName},
    ),
    builder: (context) =>
        AuthorBlogsPage(authorId: authorId, authorName: authorName),
  );

  final String authorId;
  final String authorName;

  const AuthorBlogsPage({
    super.key,
    required this.authorId,
    required this.authorName,
  });

  @override
  State<AuthorBlogsPage> createState() => _AuthorBlogsPageState();
}

class _AuthorBlogsPageState extends State<AuthorBlogsPage> {
  @override
  void initState() {
    super.initState();
    context.read<BlogBloc>().add(BlogFetchAllBlogs());
  }

  Future<void> _onRefresh() async {
    context.read<BlogBloc>().add(BlogFetchAllBlogs());
    await Future.delayed(const Duration(seconds: 1));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.of(context).pushAndRemoveUntil(
              BlogPage.route(),
              (route) => route.settings.name == BlogPage.routeName,
            );
          },
        ),
        title: Text('${widget.authorName} posts'),
        centerTitle: true,
      ),
      body: BlocConsumer<BlogBloc, BlogState>(
        listener: (context, state) {
          if (state is BlogFailure) {
            showSnackbar(context, state.error);
          }
        },
        builder: (context, state) {
          if (state is BlogLoading) {
            return const Loader();
          }
          if (state is BlogsDisplaySuccess) {
            final authorBlogs = state.blogs
                .where((blog) => blog.posterId == widget.authorId)
                .toList();

            authorBlogs.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

            return RefreshIndicator(
              onRefresh: _onRefresh,
              child: authorBlogs.isEmpty
                  ? Center(
                      child: Text(
                        '${widget.authorName} No posts yet.',
                        style: const TextStyle(
                          fontSize: 16,
                          color: AppPallete.greyColor,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.only(top: 8.0),
                      itemCount: authorBlogs.length,
                      itemBuilder: (context, index) {
                        final blog = authorBlogs[index];
                        return BlogCard(blog: blog);
                      },
                    ),
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}
