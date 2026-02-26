import 'dart:async';
import 'dart:io';

import 'package:mistralai_dart/mistralai_dart.dart';

import 'env_info.dart';
import 'prompt.dart';

/// Mistral client wrapper: streaming chat completion with optional progress to stderr.
/// When [baseUrl] is set (e.g. http://localhost:11434/v1 for Ollama), requests go there instead of Mistral API.
class MistralClient {
  MistralClient({required String apiKey, String? baseUrl})
      : _client = MistralAIClient(apiKey: apiKey, baseUrl: baseUrl);

  final MistralAIClient _client;

  /// Runs a streaming chat completion, shows "Generating commands…" on stderr,
  /// accumulates the full assistant content and returns it.
  Future<String> streamCompletion({
    required EnvInfo env,
    required String userPrompt,
    required String model,
    void Function(String)? onProgress,
  }) async {
    final request = ChatCompletionRequest(
      model: ChatCompletionModel.modelId(model),
      messages: Prompt.messages(env: env, userPrompt: userPrompt),
      stream: true,
    );

    final buffer = StringBuffer();
    final stream = _client.createChatCompletionStream(request: request);

    await for (final chunk in stream) {
      for (final choice in chunk.choices) {
        final content = choice.delta.content;
        if (content != null && content.isNotEmpty) {
          buffer.write(content);
          onProgress?.call(content);
        }
      }
    }

    return buffer.toString();
  }
}

/// Starts a spinner + "Generating commands…" on stderr. Returns a function to stop and clear it.
void Function() startStreamingSpinner() {
  const chars = r'-\|/';
  var i = 0;
  Timer? timer;
  timer = Timer.periodic(const Duration(milliseconds: 100), (_) {
    i = (i + 1) % chars.length;
    stderr.write('\r  ${chars[i]} Generating commands…   ');
  });
  return () {
    timer?.cancel();
    stderr.write('\r${' ' * 30}\r');
  };
}
