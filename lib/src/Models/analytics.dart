class PredictionResponse {
  final String prediction;
  final String article;

  PredictionResponse({
    required this.prediction,
    required this.article,
  });

  factory PredictionResponse.fromJson(Map<String, dynamic> json) {
    return PredictionResponse(
      prediction: json['prediction'],
      article: json['article'],
    );
  }
}