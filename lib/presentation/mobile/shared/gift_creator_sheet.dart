import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/utils/providers.dart';
import '../../../data/models/user_model.dart';

class GiftCreatorSheet extends ConsumerWidget {
  final UserModel creator;
  const GiftCreatorSheet({super.key, required this.creator});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userProfileAsync = ref.watch(userProfileProvider);
    
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: userProfileAsync.when(
        data: (user) {
          if (user == null) return const Center(child: Text("Please login to send gifts"));
          
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Gift ${creator.email.split('@')[0]}", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text("Your Balance: ${user.tokens} Tokens", style: TextStyle(color: Colors.grey.shade600)),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildGiftOption(context, ref, user.uid, 10),
                  _buildGiftOption(context, ref, user.uid, 50),
                  _buildGiftOption(context, ref, user.uid, 100),
                ],
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Cancel"),
                ),
              ),
              const SizedBox(height: 16),
            ],
          );
        },
        loading: () => const SizedBox(height: 200, child: Center(child: CircularProgressIndicator())),
        error: (e, s) => Center(child: Text("Error: $e")),
      ),
    );
  }

  Widget _buildGiftOption(BuildContext context, WidgetRef ref, String fromUid, int amount) {
    return InkWell(
      onTap: () async {
        try {
          await ref.read(userRepositoryProvider).sendGift(fromUid, creator.uid, amount);
          ref.invalidate(userProfileProvider);
          if (context.mounted) {
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Sent $amount tokens to ${creator.email.split('@')[0]}!")));
          }
        } catch (e) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
          }
        }
      },
      child: Column(
        children: [
          const Icon(Icons.stars, color: Colors.orange, size: 40),
          const SizedBox(height: 8),
          Text("$amount", style: const TextStyle(fontWeight: FontWeight.bold)),
          const Text("Tokens", style: TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
