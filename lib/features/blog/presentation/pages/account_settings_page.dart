import 'package:blog_app/core/common/widgets/cubits/app_user/app_user_cubit.dart';
import 'package:blog_app/features/auth/presentation/pages/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:blog_app/core/utils/show_snackbar.dart';

class AccountSettingsPage extends StatelessWidget {
  static MaterialPageRoute route() =>
      MaterialPageRoute(builder: (context) => const AccountSettingsPage());

  const AccountSettingsPage({super.key});

  // Hesap silme işlemini yöneten metod
  void _deleteAccount(BuildContext context) async {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Hesabı Sil'),
          content: const Text(
            'Hesabınızı silmek istediğinizden emin misiniz? Bu işlem geri alınamaz.',
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('İptal'),
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
            ),
            TextButton(
              child: const Text('Sil', style: TextStyle(color: Colors.red)),
              onPressed: () async {
                Navigator.of(dialogContext).pop();

                final user =
                    (context.read<AppUserCubit>().state as AppUserLoggedIn)
                        .user;

                final res = await Supabase.instance.client.rpc(
                  'delete_user_and_profile',
                  params: {'user_id_input': user.id},
                );

                if (res != null && res.error != null) {
                  // ignore: use_build_context_synchronously
                  showSnackbar(context, res.error!.message);
                } else {
                  await Supabase.instance.client.auth.signOut();

                  // Widget aktif mi kontrolü ekledik
                  if (context.mounted) {
                    // ignore: use_build_context_synchronously
                    Navigator.of(context).pushAndRemoveUntil(
                      LoginPage.route(),
                      (Route<dynamic> route) => false,
                    );
                    // ignore: use_build_context_synchronously
                    showSnackbar(context, 'Hesabınız başarıyla silindi.');
                  }
                }
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Account Settings'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ListTile(
              leading: const Icon(Icons.delete, color: Colors.red),
              title: const Text(
                'Hesabı Sil',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () => _deleteAccount(context),
            ),
            const Divider(),
          ],
        ),
      ),
    );
  }
}
