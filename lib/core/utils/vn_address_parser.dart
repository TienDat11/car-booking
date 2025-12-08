class AddressParts {
  final String? displayName;
  final String? name;
  final String? houseNumber;
  final String? street;
  final String? ward;
  final String? district;
  final String? province;
  final String? extra;

  const AddressParts({
    this.displayName,
    this.name,
    this.houseNumber,
    this.street,
    this.ward,
    this.district,
    this.province,
    this.extra,
  });

  @override
  String toString() {
    return 'AddressParts(displayName: $displayName, name: $name, houseNumber: $houseNumber, street: $street, ward: $ward, district: $district, province: $province, extra: $extra)';
  }
}

AddressParts parseVietnameseAddress(String input) {
  final original = input.trim();
  if (original.isEmpty) return const AddressParts();

  String? name;
  String? houseNumber;
  String? street;
  String? ward;
  String? district;
  String? province;
  String? extra;

  List<String> tokens = original
      .split(',')
      .map((t) => t.trim())
      .where((t) => t.isNotEmpty)
      .toList();
  tokens = tokens.where((t) => t.toLowerCase() != 'việt nam').toList();

  final wardReg = RegExp(r'\bPhường\s+(.+)$', caseSensitive: false);
  final wardAltReg = RegExp(r'\bP\.\s*(.+)$', caseSensitive: false);
  final provinceReg = RegExp(r'\bThành phố\s+(.+)$', caseSensitive: false);
  final provinceAltReg = RegExp(r'\bTP\.?\s*(.+)$', caseSensitive: false);
  final districtReg = RegExp(
      r'\b(Quận|Q\.|Huyện|Thị xã|Thị trấn|Thành phố thuộc tỉnh)\b',
      caseSensitive: false);

  final houseStreetReg =
      RegExp(r'^\s*([0-9]{1,4}[A-Za-z0-9\-\/]*)\b(?:\s+(.+))?');
  final leadingNumberOnly = RegExp(r'^\s*([0-9]{1,4}[A-Za-z0-9\-\/]*)\s*$');

  String joinExtra(String prev, String next) {
    if (prev.isEmpty) return next;
    final parts = prev.split(',').map((p) => p.trim()).toList();
    if (!parts.contains(next)) parts.add(next);
    return parts.join(', ');
  }

  for (int i = 0; i < tokens.length; i++) {
    final t = tokens[i];

    final wardMatch = wardReg.firstMatch(t) ?? wardAltReg.firstMatch(t);
    if (wardMatch != null) {
      ward = wardMatch.group(1)!.trim();
      continue;
    }

    final provMatch = provinceReg.firstMatch(t) ?? provinceAltReg.firstMatch(t);
    if (provMatch != null) {
      province = provMatch.group(1)!.trim();
      continue;
    }

    if (districtReg.hasMatch(t)) {
      district = t;
      continue;
    }

    if (i + 1 < tokens.length) {
      final next = tokens[i + 1];
      if (houseStreetReg.hasMatch(next) && !houseStreetReg.hasMatch(t)) {
        extra = (extra == null || extra.isEmpty) ? t : joinExtra(extra, t);
        continue;
      }
    }

    final hsMatch = houseStreetReg.firstMatch(t);
    if (hsMatch != null) {
      final house = hsMatch.group(1) ?? '';
      final rest = (hsMatch.group(2) ?? '').trim();

      if (rest.isEmpty && i + 1 < tokens.length) {
        final next = tokens[i + 1];
        final nextIsWard = wardReg.hasMatch(next) || wardAltReg.hasMatch(next);
        final nextIsProv =
            provinceReg.hasMatch(next) || provinceAltReg.hasMatch(next);
        final nextIsDistrict = districtReg.hasMatch(next);
        if (!nextIsWard && !nextIsProv && !nextIsDistrict) {
          houseNumber = house;
          street = next;
          i += 1;
          continue;
        }
      }

      houseNumber = house;
      if (rest.isNotEmpty) street = rest;
      continue;
    }

    final onlyNum = leadingNumberOnly.firstMatch(t);
    if (onlyNum != null && (houseNumber == null || houseNumber.isEmpty)) {
      houseNumber = onlyNum.group(1)!.trim();
      continue;
    }

    if ((street == null || street.isEmpty) && !RegExp(r'^\d+$').hasMatch(t)) {
      street = t;
    } else {
      extra = (extra == null || extra.isEmpty) ? t : joinExtra(extra, t);
    }
  }

  if (street == null || street.isEmpty) {
    for (final t in tokens) {
      if (!wardReg.hasMatch(t) &&
          !provinceReg.hasMatch(t) &&
          !districtReg.hasMatch(t) &&
          !RegExp(r'^\d+$').hasMatch(t)) {
        street = t;
        break;
      }
    }
  }

  // FALLBACK CITY (full VN 63 tỉnh)
  // ------------------------
  if (province == null) {
    final lower = original.toLowerCase();

    final Map<String, List<String>> provinceKeywords = {
      'Hà Nội': ['hà nội', 'ha noi', 'hn'],
      'Hồ Chí Minh': [
        'hồ chí minh',
        'ho chi minh',
        'hcm',
        'sài gòn',
        'sai gon',
        'sg'
      ],
      'Đà Nẵng': ['đà nẵng', 'da nang'],
      'Hải Phòng': ['hải phòng', 'hai phong'],
      'Cần Thơ': ['cần thơ', 'can tho'],
      'An Giang': ['an giang'],
      'Bà Rịa - Vũng Tàu': ['bà rịa', 'ba ria', 'vũng tàu', 'vung tau'],
      'Bắc Giang': ['bắc giang', 'bac giang'],
      'Bắc Kạn': ['bắc kạn', 'bac kan'],
      'Bạc Liêu': ['bạc liêu', 'bac lieu'],
      'Bắc Ninh': ['bắc ninh', 'bac ninh'],
      'Bến Tre': ['bến tre', 'ben tre'],
      'Bình Định': ['bình định', 'binh dinh', 'quy nhơn', 'quy nhon'],
      'Bình Dương': ['bình dương', 'binh duong'],
      'Bình Phước': ['bình phước', 'binh phuoc'],
      'Bình Thuận': ['bình thuận', 'binh thuan', 'phan thiết', 'phan thiet'],
      'Cà Mau': ['cà mau', 'ca mau'],
      'Cao Bằng': ['cao bằng', 'cao bang'],
      'Đắk Lắk': ['đắk lắk', 'dak lak', 'buôn ma thuột', 'buon ma thuot'],
      'Đắk Nông': ['đắk nông', 'dak nong'],
      'Điện Biên': ['điện biên', 'dien bien'],
      'Đồng Nai': ['đồng nai', 'dong nai', 'biên hòa', 'bien hoa'],
      'Đồng Tháp': ['đồng tháp', 'dong thap'],
      'Gia Lai': ['gia lai', 'pleiku'],
      'Hà Giang': ['hà giang', 'ha giang'],
      'Hà Nam': ['hà nam', 'ha nam'],
      'Hà Tĩnh': ['hà tĩnh', 'ha tinh'],
      'Hải Dương': ['hải dương', 'hai duong'],
      'Hậu Giang': ['hậu giang', 'hau giang'],
      'Hòa Bình': ['hòa bình', 'hoa binh'],
      'Hưng Yên': ['hưng yên', 'hung yen'],
      'Khánh Hòa': ['khánh hòa', 'khanh hoa', 'nha trang'],
      'Kiên Giang': ['kiên giang', 'kien giang', 'phú quốc', 'phu quoc'],
      'Kon Tum': ['kon tum'],
      'Lai Châu': ['lai châu', 'lai chau'],
      'Lâm Đồng': [
        'lâm đồng',
        'lam dong',
        'đà lạt',
        'da lat',
        'liên khương',
        'lien khuong'
      ],
      'Lạng Sơn': ['lạng sơn', 'lang son'],
      'Lào Cai': ['lào cai', 'lao cai', 'sa pa', 'sapa'],
      'Long An': ['long an'],
      'Nam Định': ['nam định', 'nam dinh'],
      'Nghệ An': ['nghệ an', 'nghe an', 'vinh'],
      'Ninh Bình': ['ninh bình', 'ninh binh', 'tràng an', 'trang an'],
      'Ninh Thuận': ['ninh thuận', 'ninh thuan', 'phan rang'],
      'Phú Thọ': ['phú thọ', 'phu tho'],
      'Phú Yên': ['phú yên', 'phu yen', 'tuy hòa', 'tuy hoa'],
      'Quảng Bình': ['quảng bình', 'quang binh', 'đồng hới', 'dong hoi'],
      'Quảng Nam': [
        'quảng nam',
        'quang nam',
        'hội an',
        'hoi an',
        'tam kỳ',
        'tam ky'
      ],
      'Quảng Ngãi': ['quảng ngãi', 'quang ngai'],
      'Quảng Ninh': ['quảng ninh', 'quang ninh', 'hạ long', 'ha long'],
      'Quảng Trị': ['quảng trị', 'quang tri'],
      'Sóc Trăng': ['sóc trăng', 'soc trang'],
      'Sơn La': ['sơn la', 'son la'],
      'Tây Ninh': ['tây ninh', 'tay ninh'],
      'Thái Bình': ['thái bình', 'thai binh'],
      'Thái Nguyên': ['thái nguyên', 'thai nguyen'],
      'Thanh Hóa': ['thanh hóa', 'thanh hoa'],
      'Thừa Thiên Huế': ['thừa thiên huế', 'thua thien hue', 'huế', 'hue'],
      'Tiền Giang': ['tiền giang', 'tien giang', 'mỹ tho', 'my tho'],
      'Trà Vinh': ['trà vinh', 'tra vinh'],
      'Tuyên Quang': ['tuyên quang', 'tuyen quang'],
      'Vĩnh Long': ['vĩnh long', 'vinh long'],
      'Vĩnh Phúc': ['vĩnh phúc', 'vinh phuc'],
      'Yên Bái': ['yên bái', 'yen bai'],
    };

    for (final entry in provinceKeywords.entries) {
      for (final keyword in entry.value) {
        if (lower.contains(keyword)) {
          province = entry.key;
          break;
        }
      }
      if (province != null) break;
    }
  }

  final displayPartsForName = <String>[];
  if (houseNumber != null && houseNumber.isNotEmpty)
    displayPartsForName.add(houseNumber);
  if (street != null && street.isNotEmpty) displayPartsForName.add(street);
  if (ward != null && ward.isNotEmpty) displayPartsForName.add('Phường $ward');
  if (province != null && province.isNotEmpty)
    displayPartsForName.add(province);
  name = displayPartsForName.isNotEmpty ? displayPartsForName.join(', ') : null;

  String? displayName;
  final houseTrim = (houseNumber ?? '').trim();
  final streetTrim = (street ?? '').trim();
  final wardTrim = (ward ?? '').trim();
  final provinceTrim = (province ?? '').trim();

  String streetWithHouse;
  if (houseTrim.isNotEmpty) {
    if (streetTrim.isNotEmpty &&
        RegExp(r'^\s*' + RegExp.escape(houseTrim)).hasMatch(streetTrim)) {
      streetWithHouse = streetTrim;
    } else if (streetTrim.isNotEmpty) {
      streetWithHouse = '$houseTrim $streetTrim';
    } else {
      streetWithHouse = houseTrim;
    }
  } else {
    streetWithHouse = streetTrim;
  }

  final displayParts = <String>[];
  if (streetWithHouse.isNotEmpty) displayParts.add(streetWithHouse);
  if (wardTrim.isNotEmpty) displayParts.add('Phường $wardTrim');
  if (provinceTrim.isNotEmpty) displayParts.add('Thành phố $provinceTrim');

  if (displayParts.isNotEmpty) {
    displayName = '${displayParts.join(', ')}, Việt Nam';
  } else {
    displayName = original;
  }

  String? nullIfEmpty(String? s) =>
      (s == null || s.trim().isEmpty) ? null : s.trim();

  return AddressParts(
    displayName: nullIfEmpty(displayName),
    name: nullIfEmpty(name),
    houseNumber: nullIfEmpty(houseNumber),
    street: nullIfEmpty(street),
    ward: nullIfEmpty(ward),
    district: nullIfEmpty(district),
    province: nullIfEmpty(province),
    extra: nullIfEmpty(extra),
  );
}
