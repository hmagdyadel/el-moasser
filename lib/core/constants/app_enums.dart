enum GenderTypeEnum{
  male,
  female,
}

enum UserTypeEnum{
  student,
  parent,
  teacher,
}

enum AccessLevelEnum {
  subscribed(1, 'subscribed'),
  free(2, 'free'),
  paid(3, 'paid');

  final int value;
  final String name;

  const AccessLevelEnum(this.value, this.name);
}