abstract interface class Repository {
  Future<String> aiRequest({
    required String model,
    required String message,
    required String apiKey,
  });
}
