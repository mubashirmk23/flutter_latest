import 'package:hive/hive.dart';

part 'floating_hive.g.dart';

@HiveType(typeId: 0)
class FloatingHive extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  int age;

  @HiveField(2)
  String? imagePath;

  FloatingHive({
    required this.name,
    required this.age,
    this.imagePath,
  });
}
