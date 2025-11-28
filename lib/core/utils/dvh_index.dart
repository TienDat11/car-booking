// coverage:ignore-file
// Build chỉ-mục từ dữ liệu DVHCVN (tỉnh/thành - quận/huyện - phường/xã)

import 'package:carbooking/data/data-source/dvhcvn.dart' as dvh;

/// Hàm bỏ dấu tiếng Việt (giữ nguyên chữ/số).
/// Bỏ dấu tiếng Việt an toàn (Unicode) bằng RegExp thay thế theo nhóm ký tự.
/// Tránh lỗi RangeError do map theo chỉ số giữa 2 chuỗi.
String noAccent(String s) {
  var out = s;

  // lower
  out = out.replaceAll(RegExp(r'[àáạảãâầấậẩẫăằắặẳẵ]', unicode: true), 'a');
  out = out.replaceAll(RegExp(r'[èéẹẻẽêềếệểễ]', unicode: true), 'e');
  out = out.replaceAll(RegExp(r'[ìíịỉĩ]', unicode: true), 'i');
  out = out.replaceAll(RegExp(r'[òóọỏõôồốộổỗơờớợởỡ]', unicode: true), 'o');
  out = out.replaceAll(RegExp(r'[ùúụủũưừứựửữ]', unicode: true), 'u');
  out = out.replaceAll(RegExp(r'[ỳýỵỷỹ]', unicode: true), 'y');
  out = out.replaceAll(RegExp(r'[đ]', unicode: true), 'd');

  // upper
  out = out.replaceAll(RegExp(r'[ÀÁẠẢÃÂẦẤẬẨẪĂẰẮẶẲẴ]', unicode: true), 'A');
  out = out.replaceAll(RegExp(r'[ÈÉẸẺẼÊỀẾỆỂỄ]', unicode: true), 'E');
  out = out.replaceAll(RegExp(r'[ÌÍỊỈĨ]', unicode: true), 'I');
  out = out.replaceAll(RegExp(r'[ÒÓỌỎÕÔỒỐỘỔỖƠỜỚỢỞỠ]', unicode: true), 'O');
  out = out.replaceAll(RegExp(r'[ÙÚỤỦŨƯỪỨỰỬỮ]', unicode: true), 'U');
  out = out.replaceAll(RegExp(r'[ỲÝỴỶỸ]', unicode: true), 'Y');
  out = out.replaceAll(RegExp(r'[Đ]', unicode: true), 'D');

  return out;
}

/// Bỏ tiền tố hành chính (TP., Tỉnh, Quận, Huyện, Phường, ...).
String stripAdminPrefix(String input) {
  var out = input.trim();
  final patterns = [
    r'^(TP\.?|Thành phố)\s*',
    r'^(Tỉnh)\s*',
    r'^(Quận|Q\.)\s*',
    r'^(Huyện|H\.)\s*',
    r'^(Thị xã|TX\.)\s*',
    r'^(Phường|P\.)\s*',
    r'^(Xã|X\.)\s*',
    r'^(Thị trấn|TT\.)\s*',
  ];
  for (final p in patterns) {
    out = out.replaceFirst(RegExp(p, caseSensitive: false), '');
  }
  return out.trim().replaceAll(RegExp(r'\s+'), ' ');
}

/// Chuẩn hoá so khớp: bỏ dấu + bỏ tiền tố + lowercase + rút gọn khoảng trắng.
String canon(String s) => noAccent(stripAdminPrefix(s))
    .toLowerCase()
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim();

bool containsCanon(String haystackCanon, String needleCanon) =>
    haystackCanon.contains(needleCanon);

/// Singleton chỉ-mục DVH (build 1 lần ở runtime).
class DvhIndex {
  static final DvhIndex _instance = DvhIndex._();
  factory DvhIndex() => _instance;

  DvhIndex._() {
    final root = dvh.parseDvhcvnJson();

    for (final l1 in root.data) {
      final pCanon = canon(l1.name);
      provinces[pCanon] = l1.name; // tên hiển thị
      for (final l2 in l1.level2s) {
        final dCanon = canon(l2.name);
        districtToProvince[dCanon] = pCanon;
        districtsByProvince.putIfAbsent(pCanon, () => {})[dCanon] = l2.name;

        for (final l3 in l2.level3s) {
          final wCanon = canon(l3.name);
          wardToDistrict[wCanon] = dCanon;
          wardsByDistrict.putIfAbsent(dCanon, () => {})[wCanon] = l3.name;
        }
      }
    }
  }

  /// canonProvince -> displayProvince
  final Map<String, String> provinces = {};

  /// canonProvince -> (canonDistrict -> displayDistrict)
  final Map<String, Map<String, String>> districtsByProvince = {};

  /// canonDistrict -> (canonWard -> displayWard)
  final Map<String, Map<String, String>> wardsByDistrict = {};

  /// canonDistrict -> canonProvince
  final Map<String, String> districtToProvince = {};

  /// canonWard -> canonDistrict
  final Map<String, String> wardToDistrict = {};

  // ============== Match helpers (public) ==============

  String? matchProvince(String seg) {
    final c = canon(seg);
    if (provinces.containsKey(c)) return provinces[c];
    // substring match
    for (final entry in provinces.entries) {
      if (containsCanon(c, entry.key)) return entry.value;
    }
    return null;
  }

  String? matchDistrict(String seg, {String? canonProvince}) {
    final c = canon(seg);

    Iterable<MapEntry<String, String>> candidates() sync* {
      if (canonProvince != null &&
          districtsByProvince.containsKey(canonProvince)) {
        yield* districtsByProvince[canonProvince]!.entries;
      } else {
        for (final mp in districtsByProvince.values) {
          yield* mp.entries;
        }
      }
    }

    // full match
    for (final e in candidates()) {
      if (e.key == c) return e.value;
    }
    // substring (ưu tiên match dài nhất)
    String? bestName;
    int bestLen = -1;
    for (final e in candidates()) {
      if (containsCanon(c, e.key) && e.key.length > bestLen) {
        bestLen = e.key.length;
        bestName = e.value;
      }
    }
    return bestName;
  }

  String? matchWard(String seg, {String? canonDistrict}) {
    final c = canon(seg);

    Iterable<MapEntry<String, String>> candidates() sync* {
      if (canonDistrict != null && wardsByDistrict.containsKey(canonDistrict)) {
        yield* wardsByDistrict[canonDistrict]!.entries;
      } else {
        for (final mp in wardsByDistrict.values) {
          yield* mp.entries;
        }
      }
    }

    // full match
    for (final e in candidates()) {
      if (e.key == c) return e.value;
    }
    // substring (ưu tiên match dài nhất)
    String? bestName;
    int bestLen = -1;
    for (final e in candidates()) {
      if (containsCanon(c, e.key) && e.key.length > bestLen) {
        bestLen = e.key.length;
        bestName = e.value;
      }
    }
    return bestName;
  }
}
