import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/utils/payment_service.dart';
import '../../../core/utils/providers.dart';

class BuyTokensSheet extends ConsumerWidget {
  const BuyTokensSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text("Top Up Your Wallet", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text("Buy tokens to support your favorite creators"),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildBuyOption(context, ref, 10, 1.00),
              _buildBuyOption(context, ref, 50, 4.50),
              _buildBuyOption(context, ref, 100, 8.00),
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
      ),
    );
  }

  Widget _buildBuyOption(BuildContext context, WidgetRef ref, int tokens, double price) {
    return InkWell(
      onTap: () {
        final user = ref.read(firebaseAuthProvider).currentUser;
        if (user == null || user.email == null) return;
        
        PaymentService.checkoutWithPaystack(
          context: context,
          email: user.email!,
          amount: (price * 100).toInt(), // Simplified: amount in "units" for Paystack
          onSuccess: (refStr) async {
            await ref.read(userRepositoryProvider).buyTokens(user.uid, tokens);
            ref.invalidate(userProfileProvider);
            if (context.mounted) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Success! Added $tokens tokens to your wallet.")));
            }
          },
          onError: (msg) {
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Payment Failed: $msg")));
            }
          },
        );
      },
      child: Column(
        children: [
          const Icon(Icons.account_balance_wallet, color: Colors.deepPurple, size: 40),
          const SizedBox(height: 8),
          Text("$tokens", style: const TextStyle(fontWeight: FontWeight.bold)),
          Text("\$$price", style: TextStyle(color: Colors.grey.shade600)),
        ],
      ),
    );
  }
}
