import 'package:flutter/material.dart';

class TokenPurchaseSheet extends StatelessWidget {
  const TokenPurchaseSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text("Support this Creator", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text("Select a gift amount to send"),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildTokenOption(context, 10, "1.00"),
              _buildTokenOption(context, 50, "4.50"),
              _buildTokenOption(context, 100, "8.00"),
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

  Widget _buildTokenOption(BuildContext context, int tokens, String price) {
    return InkWell(
      onTap: () {
        // Logic to trigger Paystack checkout
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Processing payment for $tokens tokens...")));
      },
      child: Column(
        children: [
          const Icon(Icons.stars, color: Colors.orange, size: 40),
          const SizedBox(height: 8),
          Text("$tokens Tokens", style: const TextStyle(fontWeight: FontWeight.bold)),
          Text("\$$price", style: TextStyle(color: Colors.grey.shade600)),
        ],
      ),
    );
  }
}
