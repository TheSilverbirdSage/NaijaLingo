import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/env_config.dart';

abstract class AiProvider {
  Future<String> translateText({
    required String text,
    required String sourceLanguage,
    required String targetLanguage,
  });
}

class GeminiAiService implements AiProvider {
  GeminiAiService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  @override
  Future<String> translateText({
    required String text,
    required String sourceLanguage,
    required String targetLanguage,
  }) async {
    if (text.trim().isEmpty) {
      throw ArgumentError('Enter text to translate.');
    }

    if (!EnvConfig.hasGeminiKey) {
      await Future<void>.delayed(const Duration(milliseconds: 650));
      return _mockTranslation(text, sourceLanguage, targetLanguage);
    }

    final uri = Uri.https(
      'generativelanguage.googleapis.com',
      '/${EnvConfig.geminiApiVersion}/models/${EnvConfig.geminiModel}:generateContent',
    );

    final prompt =
        '''
Translate this text from $sourceLanguage to $targetLanguage.
Return only the translated text. Keep tone natural for Nigerian local speech.

Text:
$text
''';

    try {
      final response = await _client
          .post(
            uri,
            headers: {
              'Content-Type': 'application/json',
              'x-goog-api-key': EnvConfig.geminiApiKey,
            },
            body: jsonEncode({
              'contents': [
                {
                  'parts': [
                    {'text': prompt},
                  ],
                },
              ],
            }),
          )
          .timeout(const Duration(seconds: 25));

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw _GeminiApiException.fromResponse(response);
      }

      final json = jsonDecode(response.body) as Map<String, dynamic>;
      final candidates = json['candidates'] as List<dynamic>?;
      final parts =
          candidates?.firstOrNull?['content']?['parts'] as List<dynamic>?;
      final translated = parts?.firstOrNull?['text'] as String?;

      if (translated == null || translated.trim().isEmpty) {
        throw Exception('Gemini returned an empty translation.');
      }

      return translated.trim();
    } catch (error) {
      if (error is _GeminiApiException) {
        throw Exception(error.message);
      }
      throw Exception(
        'Could not reach Gemini. Check your internet connection and API key.',
      );
    }
  }

  String _mockTranslation(
    String text,
    String sourceLanguage,
    String targetLanguage,
  ) {
    final samples = {
      'Nigerian Pidgin': 'Na so dem go talk am: $text',
      'Yoruba': 'Itumo Yoruba fun: $text',
      'Igbo': 'Ntụgharị Igbo maka: $text',
      'Hausa': 'Fassarar Hausa ga: $text',
      'English': 'English translation: $text',
    };
    return samples[targetLanguage] ?? 'Translated to $targetLanguage: $text';
  }
}

class _GeminiApiException implements Exception {
  const _GeminiApiException(this.message);

  final String message;

  factory _GeminiApiException.fromResponse(http.Response response) {
    try {
      final body = jsonDecode(response.body) as Map<String, dynamic>;
      final error = body['error'] as Map<String, dynamic>?;
      final message = error?['message'] as String?;
      if (message != null && message.trim().isNotEmpty) {
        return _GeminiApiException('Gemini error: $message');
      }
    } catch (_) {
      // Fall through to the generic status message.
    }

    return _GeminiApiException(
      'Gemini request failed with status ${response.statusCode}.',
    );
  }
}
