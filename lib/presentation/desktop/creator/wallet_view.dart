import 'package:flutter/material.dart';
// import '../../../core/utils/nowpayments_service.dart';

class WalletView extends StatefulWidget {
  const WalletView({super.key});

  @override
  State<WalletView> createState() => _WalletViewState();
}

class _WalletViewState extends State<WalletView> {
  final _addressController = TextEditingController();
  final _amountController = TextEditingController();
  String _selectedCurrency = "USDTTRC20";

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Wallet Balance: 1,250 Tokens", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 40),
        const Text("Withdraw Funds", style: TextStyle(fontSize: 20)),
        const SizedBox(height: 20),
        TextField(controller: _addressController, decoration: const InputDecoration(labelText: "Withdrawal Address (USDT/Mobile Money)", border: OutlineInputBorder())),
        const SizedBox(height: 20),
        TextField(controller: _amountController, decoration: const InputDecoration(labelText: "Amount", border: OutlineInputBorder()), keyboardType: TextInputType.number),
        const SizedBox(height: 20),
        DropdownButton<String>(
          value: _selectedCurrency,
          onChanged: (val) => setState(() => _selectedCurrency = val!),
          items: const [
            DropdownMenuItem(value: "USDTTRC20", child: Text("USDT (TRC20)")),
            DropdownMenuItem(value: "MOBILE_MONEY", child: Text("Mobile Money")),
          ],
        ),
        const SizedBox(height: 40),
        ElevatedButton(
          onPressed: () {
            // Call NowPaymentsService or Paystack Payout logic
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Withdrawal Request Submitted")));
          },
          child: const Text("Request Withdrawal"),
        ),
      ],
    );
  }
}
