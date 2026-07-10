class Client {
  final String id; // كود العميل الفريد
  final String name; // اسم صيدلية العميل أو المخزن
  final String phone; // رقم التليفون
  final String address; // العنوان
  final double creditLimit; // الحد الائتماني (أقصى مبلغ يقدر يسحبه آجل)
  double currentBalance; // الرصيد الحالي (شيلنا final عشان الرصيد بيزيد ويقل مع الحسابات)

  Client({
    required this.id,
    required this.name,
    required this.phone,
    required this.address,
    required this.creditLimit,
    required this.currentBalance,
  });
}