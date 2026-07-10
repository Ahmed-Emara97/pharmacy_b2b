class Batch {
  final String id; // كود التشغيلة الفريد (UUID)
  final String medicineId; // كود الدواء المرتبط بالتشغيلة دي (عشان نربطهم بجدول الدواء)
  final String batchNumber; // رقم التشغيلة المكتوب على العلبة
  final DateTime expiryDate; // تاريخ انتهاء الصلاحية (DateTime عشان الحسابات)
  final double purchasePrice; // سعر الشراء (double عشان الكسور والقرش)
  final double publicPrice; // سعر البيع الرسمي للجمهور
  int quantity; // الكمية المتاحة (انت شلت كلمة final هنا عشان الكمية هتنقص وتزيد مع البيع والمرتجع)

  // الـ Constructor الخاص بالتشغيلة
  Batch({
    required this.id,
    required this.medicineId,
    required this.batchNumber,
    required this.expiryDate,
    required this.purchasePrice,
    required this.publicPrice,
    required this.quantity,
  });
}