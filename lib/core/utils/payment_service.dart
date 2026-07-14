import 'package:flutter/material.dart';
import 'package:flutter_paystack_plus/flutter_paystack_plus.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class PaymentService {
  static Future<void> checkoutWithPaystack({
    required BuildContext context,
    required String email,
    required int amount,
    required Function(String reference) onSuccess,
    required Function(String message) onError,
  }) async {
    final publicKey = dotenv.get('PAYSTACK_PUBLIC_KEY');
    
    try {
      await FlutterPaystackPlus.openPaystackPopup(
        publicKey: publicKey,
        customerEmail: email,
        amount: (amount * 100).toString(),
        reference: DateTime.now().millisecondsSinceEpoch.toString(),
        onClosed: () => onError("Payment Closed"),
        onSuccess: () => onSuccess("Transaction Successful"),
      );
    } catch (e) {
      onError(e.toString());
    }
  }
}
