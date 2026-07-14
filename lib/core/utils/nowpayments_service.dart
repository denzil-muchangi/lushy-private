import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class NowPaymentsService {
  final String _baseUrl = 'https://api.nowpayments.io/v1';

  Future<Map<String, dynamic>> createPayout({
    required String address,
    required double amount,
    required String currency,
  }) async {
    final apiKey = dotenv.get('NOWPAYMENTS_API_KEY');
    
    final response = await http.post(
      Uri.parse('$_baseUrl/payout'),
      headers: {
        'x-api-key': apiKey,
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'address': address,
        'amount': amount,
        'currency': currency,
        // Additional required fields based on NOWPayments API
      }),
    );

    return jsonDecode(response.body);
  }
}
