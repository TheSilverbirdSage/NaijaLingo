abstract class EnvConfig {
  static const geminiApiKey = String.fromEnvironment('GEMINI_API_KEY');
  static const geminiApiVersion = String.fromEnvironment(
    'GEMINI_API_VERSION',
    defaultValue: 'v1',
  );
  static const geminiModel = String.fromEnvironment(
    'GEMINI_MODEL',
    defaultValue: 'gemini-3.5-flash',
  );
  static bool get hasGeminiKey => geminiApiKey.trim().isNotEmpty;
}
