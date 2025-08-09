import 'package:blog_app/core/common/widgets/cubits/theme/theme_cubit.dart';
import 'package:blog_app/core/common/widgets/loader.dart';
import 'package:blog_app/core/theme/app_palette.dart';
import 'package:blog_app/core/utils/show_snackbar.dart';
import 'package:blog_app/features/blog/presentation/bloc/blog_bloc.dart';
import 'package:blog_app/features/blog/presentation/pages/add_new_blog_page.dart';
import 'package:blog_app/features/blog/presentation/pages/settings_page.dart';
import 'package:blog_app/features/blog/presentation/widgets/blog_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BlogPage extends StatefulWidget {
  static const String routeName = '/blog_page';

  static MaterialPageRoute route() =>
      MaterialPageRoute(builder: (context) => const BlogPage());
  const BlogPage({super.key});

  @override
  State<BlogPage> createState() => _BlogPageState();
}

class _BlogPageState extends State<BlogPage> {
  @override
  void initState() {
    super.initState();
    context.read<BlogBloc>().add(BlogFetchAllBlogs());
  }

  // Yenileme işlemini yapacak metodumuz
  Future<void> _onRefresh() async {
    // BlogFetchAllBlogs event'ini tekrar tetikleyerek blogları yeniden yüklüyoruz
    context.read<BlogBloc>().add(BlogFetchAllBlogs());

    // BLoC'un yeni state'inin gelmesini beklemek için küçük bir gecikme ekliyoruz.
    await Future.delayed(const Duration(seconds: 1));
  }

  @override
  Widget build(BuildContext context) {
    // Tema modunu izliyoruz. Tema değiştiğinde bu widget yeniden çizilir.
    final themeMode = context.watch<ThemeCubit>().state;
    final isDarkMode = themeMode == ThemeMode.dark;

    // Tema moduna göre hangi logonun kullanılacağına karar veriyoruz.
    final String logoPath = isDarkMode
        ? 'assets/logo1.png' // Koyu tema için
        : 'assets/logo2.png'; // Açık tema için

    // <<< BURASI YENİLENDİ
    // Tema moduna göre çizginin rengine karar veriyoruz.
    final Color dividerColor = isDarkMode
        ? const Color.fromARGB(161, 255, 255, 255)
        : Colors.black26;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.push(context, SettingsPage.route());
          },
          icon: const Icon(Icons.settings),
        ),
        title: Image.asset(logoPath, height: 130),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(
            // <<< Container'ın rengini yeni değişkene bağladık.
            color: dividerColor,
            height: 1.0,
          ),
        ),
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
            final sortedBlogs = List.of(state.blogs)
              ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

            return RefreshIndicator(
              onRefresh: _onRefresh,
              color: AppPallete.gradient3,
              backgroundColor: AppPallete.backgroundColor,
              child: ListView.builder(
                padding: const EdgeInsets.only(top: 8.0),
                itemCount: sortedBlogs.length,
                itemBuilder: (context, index) {
                  final blog = sortedBlogs[index];
                  return BlogCard(blog: blog);
                },
              ),
            );
          }
          return const SizedBox();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, AddNewBlogPage.route());
        },
        backgroundColor: Colors.orange, // Buton rengini turuncu yaptık
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ), // Beyaz renkli artı ikonu
      ),
    );
  }
}
