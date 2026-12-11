import 'package:material_ui/material_ui.dart';
import 'ai_service.dart';

class AskAiScreen extends StatefulWidget {
  const AskAiScreen({super.key});
  @override
  State<AskAiScreen> createState() => _AskAiScreenState();
}

class _AskAiScreenState extends State<AskAiScreen> {
  final _ai = AiService();
  final _controller = TextEditingController();
  Future<String>? _answerFuture; // null until the first question

  void _send() {
    final prompt = _controller.text.trim();
    if (prompt.isEmpty) return;
    setState(() {
      _answerFuture = _ai.ask(prompt); // start ONE request
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ask AI')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          Row(children: [
            Expanded(
              child: TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  hintText: 'Ask a question...',
                  border: OutlineInputBorder(),
                ),
                onSubmitted: (_) => _send(),
              ),
            ),
            const SizedBox(width: 8),
            IconButton.filled(onPressed: _send, icon: const Icon(Icons.send)),
          ]),
          const SizedBox(height: 16),
          Expanded(
            child: _answerFuture == null
                ? const Center(child: Text('Type a question and press Send'))
                : FutureBuilder<String>(
                    future: _answerFuture,
                    builder: (context, snapshot) {
                      // 1. Waiting
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      // 2. Error
                      if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      }
                      // 3. Answer
                      return SingleChildScrollView(
                        child: SelectableText(snapshot.data!),
                      );
                    },
                  ),
          ),
        ]),
      ),
    );
  }
}
