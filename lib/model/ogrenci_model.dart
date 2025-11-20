import 'package:hive/hive.dart';
part 'ogrenci_model.g.dart';

@HiveType(typeId: 1)
class Ogrenci {
  @HiveField(0)
  final int id;

   @HiveField(1)
  final String isim;

   @HiveField(2)
  final GozRenk gozRengi;

  Ogrenci(this.id, this.isim, this.gozRengi);

}

@HiveType(typeId: 2 )
enum GozRenk{
  @HiveField(0)
  siyah, 
  @HiveField(1)
  mavi, 
  @HiveField(2)
  yesil
  }
