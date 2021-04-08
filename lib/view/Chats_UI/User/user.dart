class User{
  final int id;
  final String name;

  User({
    this.id,
    this.name
  });
}

final User currentUser = User(
  id: 0,
  name: 'SAM WILSON',
);

final User steveRogers = User(
  id: 1,
  name: 'STEVE ROGERS',
);

final User buck = User(
  id: 2,
  name: 'Bucky',
);