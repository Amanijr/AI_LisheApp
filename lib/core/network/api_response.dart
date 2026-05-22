/// Helpers for the Spring Boot `GenericRestResponse` envelope and field naming.
class ApiResponse {
  ApiResponse._();

  static T? data<T>(dynamic body) {
    if (body is! Map<String, dynamic>) return null;
    return body['data'] as T?;
  }

  static Map<String, dynamic>? dataMap(dynamic body) {
    final value = data<dynamic>(body);
    if (value is Map<String, dynamic>) return value;
    if (value is Map) return Map<String, dynamic>.from(value);
    return null;
  }

  static List<Map<String, dynamic>> dataList(dynamic body) {
    final value = data<dynamic>(body);
    if (value is! List) return [];
    return value
        .whereType<Map>()
        .map((e) => Map<String, dynamic>.from(e))
        .toList();
  }

  static DateTime parseDateTime(dynamic value, {DateTime? fallback}) {
    if (value == null) return fallback ?? DateTime(1990, 1, 1);
    final raw = value.toString().trim();
    if (raw.isEmpty) return fallback ?? DateTime(1990, 1, 1);
    if (raw.length >= 10 && !raw.contains('T')) {
      return DateTime.parse('${raw.substring(0, 10)}T00:00:00');
    }
    return DateTime.parse(raw);
  }

  static String? pickString(Map<String, dynamic> json, String primary, String alt) {
    final v = json[primary] ?? json[alt];
    return v?.toString();
  }

  static double pickDouble(Map<String, dynamic> json, String primary, String alt) {
    final v = json[primary] ?? json[alt];
    return (v as num?)?.toDouble() ?? 0.0;
  }
}
