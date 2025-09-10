import 'package:hive/hive.dart';

part 'member.g.dart';

@HiveType(typeId: 0)
class Member {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String contact;

  @HiveField(3)
  String? photoPath;

  Member({
    required this.id,
    required this.name,
    required this.contact,
    this.photoPath,
  });
}
