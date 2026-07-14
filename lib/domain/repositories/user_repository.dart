import '../../data/models/user_model.dart';

abstract class UserRepository {
  Future<void> createUserProfile(UserModel user);
  Future<UserModel?> getUserProfile(String uid);
  Future<void> updateProfile(String uid, {String? bio, List<String>? socialLinks, String? role, String? profileImageUrl});
  Future<void> updateTokens(String uid, int newTokenBalance);
  Future<void> buyTokens(String uid, int tokenAmount);
  Future<void> sendGift(String fromUid, String toUid, int tokenAmount);
  Future<List<UserModel>> getCreators();
}
