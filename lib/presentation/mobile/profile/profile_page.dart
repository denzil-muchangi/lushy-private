import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/utils/providers.dart';
import '../../../data/models/user_model.dart';
import 'edit_profile_page.dart';

class MobileProfilePage extends ConsumerWidget {
  const MobileProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(userProfileProvider);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Profile"),
        actions: [
          IconButton(
            onPressed: () => ref.read(authRepositoryProvider).signOut(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: profileAsync.when(
        data: (user) {
          if (user == null) return const Center(child: Text("No user profile found"));
          
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: user.profileImageUrl != null 
                      ? NetworkImage(user.profileImageUrl!) 
                      : null,
                  child: user.profileImageUrl == null 
                      ? const Icon(Icons.person, size: 50) 
                      : null,
                ),
                const SizedBox(height: 16),
                Text(user.email, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                if (user.role == 'creator') ...[
                  const SizedBox(height: 8),
                  const Text("Creator Account", style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold)),
                ],
                const SizedBox(height: 32),
                
                if (user.role == 'viewer')
                  _buildUpgradeCard(context, ref, user.uid)
                else
                  _buildCreatorSettings(context, user),
                
                const SizedBox(height: 20),
                const ListTile(
                  leading: Icon(Icons.account_balance_wallet),
                  title: Text("Wallet"),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
                const ListTile(
                  leading: Icon(Icons.settings),
                  title: Text("Settings"),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text("Error: $e")),
      ),
    );
  }

  Widget _buildCreatorSettings(BuildContext context, UserModel user) {
    return Column(
      children: [
        ListTile(
          leading: const Icon(Icons.edit),
          title: const Text("Edit Creator Profile"),
          subtitle: const Text("Bio, Social Links, and Photo"),
          trailing: const Icon(Icons.arrow_forward_ios),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => EditProfilePage(user: user)),
            );
          },
        ),
      ],
    );
  }

  Widget _buildUpgradeCard(BuildContext context, WidgetRef ref, String uid) {
    return Card(
      color: Colors.deepPurple.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              "Share your content and earn tokens!",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                _showBecomeCreatorDialog(context, ref, uid);
              },
              child: const Text("Become a Creator"),
            ),
          ],
        ),
      ),
    );
  }

  void _showBecomeCreatorDialog(BuildContext context, WidgetRef ref, String uid) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Switch to Creator Account?"),
        content: const Text("You will be able to set up your profile, add social links, and start receiving gifts from your fans."),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () async {
              await ref.read(userRepositoryProvider).updateProfile(uid, role: 'creator');
              ref.invalidate(userProfileProvider);
              if (context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("You are now a Creator!")));
              }
            },
            child: const Text("Yes, Let's Go!"),
          ),
        ],
      ),
    );
  }
}
