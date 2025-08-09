import 'package:blog_app/core/error/exceptions.dart';
import 'package:blog_app/features/auth/data/models/user_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class AuthRemoteDataSource {
  Session? get currentUserSession;
  Future<UserModel> signUpWithEmailAndPassword({
    required String name,
    required String email,
    required String password,
  });

  Future<UserModel> loginWithEmailAndPassword({
    required String email,
    required String password,
  });
  Future<UserModel?> getCurrentUserData();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseClient supabaseClient;
  AuthRemoteDataSourceImpl(this.supabaseClient);

  @override
  Session? get currentUserSession => supabaseClient.auth.currentSession;

  @override
  Future<UserModel> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final response = await supabaseClient.auth.signInWithPassword(
        password: password,
        email: email,
      );
      if (response.user == null) {
        throw const ServerException("Kullanıcı bulunamadı!");
      }
      return UserModel(
        id: response.user!.id,
        email: response.user!.email ?? '',
        // BURASI! name'i user_metadata'dan alıp trimle
        name: (response.user!.userMetadata?['name'] as String? ?? '').trim(),
      );
    } on AuthException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> signUpWithEmailAndPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await supabaseClient.auth.signUp(
        password: password,
        email: email,
        data: {'name': name}, // 'name' user_metadata'ya kaydediliyor
      );
      if (response.user == null) {
        throw const ServerException("Kayıt olunamadı!");
      }
      return UserModel(
        id: response.user!.id,
        email: response.user!.email ?? '',
        // BURASI! name'i user_metadata'dan alıp trimle
        name: (response.user!.userMetadata?['name'] as String? ?? '').trim(),
      );
    } on AuthException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel?> getCurrentUserData() async {
    try {
      if (currentUserSession != null) {
        final currentSupabaseUser = currentUserSession!.user;

        // Profiles tablosundan 'name' sütununu çekiyoruz
        final List<Map<String, dynamic>> profileResult = await supabaseClient
            .from('profiles')
            .select('name')
            .eq('id', currentSupabaseUser.id);

        String userName = '';
        if (profileResult.isNotEmpty) {
          // BURASI! profilden gelen ismi trimle
          userName = (profileResult.first['name'] as String? ?? '').trim();
        } else {
          // BURASI! metadata'dan gelen ismi trimle (fallback)
          userName =
              (currentSupabaseUser.userMetadata?['name'] as String? ?? '')
                  .trim();
        }

        return UserModel(
          id: currentSupabaseUser.id,
          email: currentSupabaseUser.email ?? '',
          name: userName, // Trimlenmiş ismi kullan
        );
      }
      return null;
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
