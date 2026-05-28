class ApiService {

  static Future<Map<String, dynamic>?>
  analyzeMessage(String message) async {

    message = message.toLowerCase();

    List<String> emergencyWords = [

      "fire",
      "help",
      "accident",
      "emergency",
      "blood",
      "danger",
      "attack",
      "hospital",
      "earthquake",
      "murder",
      "save",
      "bomb",
      "kidnap",
      "injured",
    ];

    bool isEmergency = false;

    for (String word in emergencyWords) {

      if (message.contains(word)) {

        isEmergency = true;

        break;
      }
    }

    await Future.delayed(
      const Duration(seconds: 1),
    );

    return {

      "prediction":

      isEmergency
          ? "Emergency"
          : "Not Emergency",

      "confidence":

      isEmergency
          ? 0.98
          : 0.12,
    };
  }
}