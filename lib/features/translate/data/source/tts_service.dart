abstract class TTSService {
  Future<void> speak(String text, {required String language});
}

class MockTTSService implements TTSService {
  @override
  Future<void> speak(String text, {required String language}) async {
    // ignore: avoid_print
    print('TTS [$language]: $text');
  }
}
