/// Lightweight client-side validation before API calls.
class RequestValidators {
  RequestValidators._();

  static const int maxChatLength = 2000;
  static const int maxMealDescriptionLength = 500;
  static const double minWeightKg = 1.0;
  static const double maxWeightKg = 500.0;
  static const double minHeightCm = 50.0;
  static const double maxHeightCm = 300.0;

  static String? chatMessage(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Ujumbe hauna maudhui';
    if (text.length > maxChatLength) {
      return 'Ujumbe ni mrefu sana (kiwango cha juu $maxChatLength)';
    }
    return null;
  }

  static String? mealDescription(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Eleza mlo wako';
    if (text.length > maxMealDescriptionLength) {
      return 'Maelezo ni marefu sana (kiwango cha juu $maxMealDescriptionLength)';
    }
    return null;
  }

  static String? weightKg(double? value) {
    if (value == null) return 'Weka uzito';
    if (value < minWeightKg || value > maxWeightKg) {
      return 'Uzito si sahihi ($minWeightKg–$maxWeightKg kg)';
    }
    return null;
  }

  static String? email(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Weka barua pepe';
    if (!text.contains('@') || !text.contains('.')) {
      return 'Barua pepe si sahihi';
    }
    return null;
  }
}
