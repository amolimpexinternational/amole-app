import 'dart:convert';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;

/// Cloudflare Worker client for uploading product images to private R2.
class ProductMediaService {
  ProductMediaService({
    FirebaseAuth? auth,
    http.Client? client,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _client = client ?? http.Client();

  static const String _workerBaseUrl = String.fromEnvironment(
    'AMOLE_PRODUCT_MEDIA_WORKER_URL',
  );

  final FirebaseAuth _auth;
  final http.Client _client;

  bool get isConfigured => _workerBaseUrl.trim().isNotEmpty;

  Future<String> uploadProductImage({
    required File imageFile,
    required String productId,
    required String slot,
  }) async {
    if (!isConfigured) {
      throw Exception(
        'Cloudflare Product Media Worker URL अजून सेट केलेला नाही.',
      );
    }

    const allowedSlots = {
      'main',
      'extra-1',
      'extra-2',
      'extra-3',
      'extra-4',
    };
    if (!allowedSlots.contains(slot)) {
      throw ArgumentError.value(slot, 'slot', 'Invalid product image slot');
    }

    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('फोटो अपलोड करण्यासाठी Login आवश्यक आहे.');
    }

    final token = await user.getIdToken();
    if (token == null || token.isEmpty) {
      throw Exception('Firebase Login Token मिळाला नाही.');
    }

    final uri = Uri.parse(_workerBaseUrl).replace(
      path: '/upload',
      queryParameters: {
        'productId': productId,
        'slot': slot,
      },
    );

    final bytes = await imageFile.readAsBytes();
    if (bytes.isEmpty || bytes.length > 500 * 1024) {
      throw Exception('फोटोचा आकार 500 KB मर्यादेत असणे आवश्यक आहे.');
    }

    final response = await _client.post(
      uri,
      headers: {
        HttpHeaders.authorizationHeader: 'Bearer $token',
        HttpHeaders.contentTypeHeader: 'image/jpeg',
      },
      body: bytes,
    );

    Map<String, dynamic> data;
    try {
      data = jsonDecode(response.body) as Map<String, dynamic>;
    } catch (_) {
      throw Exception('Image Worker कडून चुकीचा प्रतिसाद मिळाला.');
    }

    if (response.statusCode != 200) {
      throw Exception(
        data['error']?.toString() ?? 'फोटो अपलोड अयशस्वी झाला.',
      );
    }

    final imageUrl = data['imageUrl']?.toString() ?? '';
    final parsedUrl = Uri.tryParse(imageUrl);
    if (parsedUrl == null ||
        (parsedUrl.scheme != 'https' && parsedUrl.scheme != 'http') ||
        parsedUrl.host.isEmpty) {
      throw Exception('Worker ने वैध फोटो URL दिला नाही.');
    }

    return imageUrl;
  }
}
