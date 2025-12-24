enum AddressTagValue { home, work, other }

class AddressTag {
  final AddressTagValue value;
  final String label;

  AddressTag({required this.value, required this.label});
}

List<AddressTag> addressTags = [
  AddressTag(label: 'Casa', value: AddressTagValue.home),
  AddressTag(label: 'Trabajo', value: AddressTagValue.work),
  AddressTag(label: 'Otro', value: AddressTagValue.other),
];
