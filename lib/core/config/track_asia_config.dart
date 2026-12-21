class TrackAsiaConfig {
  TrackAsiaConfig._();

  static const String baseUrl = 'https://maps.track-asia.com';

  static const String autocompletePath = '/api/v1/autocomplete';

  // static const String apiKey = String.fromEnvironment('TRACKASIA_API_KEY');//flutter run --dart-define=TRACKASIA_API_KEY=api_key

  static const String apiKey = "33e6e7597ceb3ffd179611671721a05760";

  static const String language = 'vi';

  static const int suggestionLimit = 5;

  static const int minimumQueryLength = 3;

  static const Duration debounceDuration = Duration(milliseconds: 400);
}
