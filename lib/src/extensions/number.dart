extension NumberX on num {
  String toStringOrEmpty() {
    return this == 0 ? "" : toString();
  }
}

extension NumberX2 on num? {
  bool equal(List<dynamic> values) {
    return values.any((element) => element == this);
  }
}
