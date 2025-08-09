import 'package:blog_app/core/common/widgets/loader.dart';
import 'package:blog_app/core/theme/app_palette.dart';
import 'package:blog_app/core/utils/format_date.dart';
import 'package:blog_app/core/utils/show_snackbar.dart';
import 'package:blog_app/features/blog/presentation/bloc/blog_bloc.dart';
import 'package:blog_app/features/blog/presentation/widgets/blog_card.dart';
import 'package:blog_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfilePage extends StatefulWidget {
  static MaterialPageRoute route() =>
      MaterialPageRoute(builder: (context) => const ProfilePage());
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();
    context.read<BlogBloc>().add(BlogFetchAllBlogs());
  }

  @override
  Widget build(BuildContext context) {
    final userState = context.watch<AuthBloc>().state;
    String userName = "Guest";
    String memberSince = "Unknown";

    if (userState is AuthSuccess) {
      userName = userState.user.name;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Profile'), centerTitle: true),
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
            final userBlogs = state.blogs
                .where((blog) => blog.posterName == userName)
                .toList();

            userBlogs.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

            // Katılma Tarihi ayarı: Eğer kullanıcının blogu varsa en eski blogun tarihi, yoksa sabit mesaj.
            if (userBlogs.isNotEmpty) {
              memberSince = formatDateBydMMMYYYY(userBlogs.last.updatedAt);
            } else {
              memberSince = "C'mon post somethin.";
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Kullanıcı Adı - Boşluk kontrolü yapıldı
                  Text(
                    '- $userName', // `Text` içinde `İsim:` ile `$userName` arasında sadece bir boşluk var.
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppPallete.greyColor,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Katılım Tarihi
                  Text(
                    'Joined At: $memberSince',
                    style: TextStyle(fontSize: 16, color: AppPallete.greyColor),
                  ),
                  const SizedBox(height: 20),

                  const Divider(color: AppPallete.borderColor, thickness: 1.0),
                  const SizedBox(height: 20),

                  const Text(
                    'Posts',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppPallete.greyColor,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Kullanıcının attığı gönderiler (BlogCard'lar)
                  userBlogs.isEmpty
                      ? const Center(
                          child: Text(
                            'No posts yet :(',
                            style: TextStyle(
                              fontSize: 16,
                              color: AppPallete.greyColor,
                            ),
                          ),
                        )
                      : ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: userBlogs.length,
                          itemBuilder: (context, index) {
                            final blog = userBlogs[index];
                            return BlogCard(blog: blog);
                          },
                        ),
                ],
              ),
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}
