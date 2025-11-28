mixin Identifiable {
  String? get id;
}

mixin HasTimestamps {
  DateTime? get createdAt;
  DateTime? get updatedAt;
}

mixin VersionedDoc {
  int? get v;
}
