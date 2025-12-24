class AddressPlacemark {
  String title;
  String subtitle;

  AddressPlacemark({required this.title, required this.subtitle});

  String get getTitle => title;
  set setTitle(String value) => title = value;

  String get getSubtitle => subtitle;
  set setSubtitle(String value) => subtitle = value;
}
