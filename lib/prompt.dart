import 'package:mistralai_dart/mistralai_dart.dart';

import 'env_info.dart';

/// Builds messages for the Mistral chat completion.
class Prompt {
  /// System message instructing the model to return only command proposals,
  /// with env context.
  static String systemMessage(EnvInfo env) {
    return '''You are a Unix command assistant. The user will describe what they want to do. Reply with ONLY one Unix commands that achieve that. No explanations. Match the user's environment specified in <env> tags.
<env>
${env.summary}
</env>''';
  }

  /// Builds the messages list: system + user.
  static List<ChatCompletionMessage> messages({
    required EnvInfo env,
    required String userPrompt,
  }) {
    return [
      ChatCompletionMessage(
        role: ChatCompletionMessageRole.system,
        content: systemMessage(env),
      ),
      ChatCompletionMessage(
        role: ChatCompletionMessageRole.user,
        content: userPrompt,
      ),
    ];
  }
}
