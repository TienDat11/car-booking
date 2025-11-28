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

  final displayPartsForName = <String>[];
  if (houseNumber != null && houseNumber.isNotEmpty) {
    displayPartsForName.add(houseNumber);
  }
  if (street != null && street.isNotEmpty) displayPartsForName.add(street);
  if (ward != null && ward.isNotEmpty) displayPartsForName.add('Phường $ward');
  if (province != null && province.isNotEmpty) {
    displayPartsForName.add(province);
  }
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
