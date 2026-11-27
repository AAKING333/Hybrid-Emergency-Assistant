import 'package:google_generative_ai/google_generative_ai.dart';

/// Thin seam over the Gemini SDK.
///
/// Keeping this abstraction lets triage logic be unit tested with canned
/// `GenerateContentResponse` values instead of live HTTP calls.
abstract class GeminiTriageClient {
  Future<GenerateContentResponse> generateContent(
    Iterable<Content> prompt, {
    List<Tool>? tools,
  });
}

/// Production client backed by the official `google_generative_ai` SDK.
class GeminiSdkClient implements GeminiTriageClient {
  GeminiSdkClient(this._model);

  final GenerativeModel _model;

  @override
  Future<GenerateContentResponse> generateContent(
    Iterable<Content> prompt, {
    List<Tool>? tools,
  }) {
    return _model.generateContent(prompt, tools: tools);
  }
}
