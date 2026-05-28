class TextPreprocessing {

  // CLEAN TEXT
  static String cleanText(String text) {

    text = text.toLowerCase();

    text = text.replaceAll(
      RegExp(r'[^\w\s]'),
      '',
    );

    return text;
  }

  // TOKENIZE TEXT
  static List<String> tokenize(String text) {

    return text.split(' ');
  }
}