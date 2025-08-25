abstract class SpeechInputService {
  Future<String> captureOnce({required String language});
}

class MockSpeechInputService implements SpeechInputService {
  @override
  Future<String> captureOnce({required String language}) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return 'Hello, how are you?';
  }
}
