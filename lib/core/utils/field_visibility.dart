/// Shared helpers to decide whether an API field carries a meaningful
/// value that deserves to be displayed in the UI.
///
/// Display rules (applied at the UI level):
/// - `null` values are hidden.
/// - `0` / `0.0` values are hidden.
/// - `""` or whitespace-only Strings are hidden.
/// - empty Lists are hidden.
/// - any other existing, meaningful value is displayed normally.
library;

/// Returns true when [value] is a non-null, non-blank String.
bool hasText(String? value) => value != null && value.trim().isNotEmpty;

/// Returns true when [value] is a non-blank String that is not a numeric
/// zero (e.g. a price coming from the API as `"0"` or `"0.0"`).
bool hasPriceText(String? value) {
  if (!hasText(value)) return false;
  final parsed = double.tryParse(value!.trim());
  if (parsed != null && parsed == 0) return false;
  return true;
}

/// Returns true when [value] is a non-null, non-zero int.
bool hasCount(int? value) => value != null && value != 0;

/// Accepts the `dynamic` numeric fields of the API model
/// (int, double or numeric String). `null`, zero and
/// unparsable values return false.
bool hasAmount(dynamic value) {
  if (value == null) return false;
  if (value is num) return value != 0;
  if (value is String) {
    final parsed = double.tryParse(value.trim());
    return parsed != null && parsed != 0;
  }
  return false;
}

/// Returns true when [value] is a non-null, non-empty List.
bool hasList(List? value) => value != null && value.isNotEmpty;

/// Parses a `dynamic` API count field (int, double or numeric String) into
/// an int, or returns null when it carries no meaningful value
/// (`null`, zero or unparsable).
int? parseCount(dynamic value) {
  if (value == null) return null;
  if (value is num) return value == 0 ? null : value.toInt();
  if (value is String) {
    final parsed = double.tryParse(value.trim());
    if (parsed == null || parsed == 0) return null;
    return parsed.toInt();
  }
  return null;
}

/// Converts a `dynamic` API field (String / num / List) into a displayable
/// trimmed String, or returns null when it carries no meaningful value.
///
/// Booleans and Maps are intentionally ignored here: booleans are rendered
/// as badges/states rather than text, and Maps have no direct display.
String? cleanText(dynamic value) {
  if (value == null) return null;
  if (value is String) {
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
  if (value is num) {
    return value == 0 ? null : value.toString();
  }
  if (value is List) {
    final parts = value
        .map((e) => e?.toString().trim())
        .where((e) => e != null && e.isNotEmpty)
        .cast<String>()
        .toList();
    return parts.isEmpty ? null : parts.join(', ');
  }
  final text = value.toString().trim();
  return text.isEmpty ? null : text;
}
