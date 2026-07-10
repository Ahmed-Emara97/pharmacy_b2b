class InvoiceItem {
  final String id; // كود السطر الفريد
  final String invoiceId; // كود الفاتورة الأصلية المرتبط بيها السطر ده
  final String medicineId; // كود الدواء
  final String batchId; // كود التشغيلة المحددة (عشان نخصم من تاريخ الصلاحية ده بالذات)
  final int quantity; // الكمية المباعة
  final int bonus; // بونص مجاني لو موجود
  final double unitPrice; // السعر اللي اتباعت بيه القطعة في اللحظة دي

  InvoiceItem({
    required this.id,
    required this.invoiceId,
    required this.medicineId,
    required this.batchId,
    required this.quantity,
    required this.bonus,
    required this.unitPrice,
  });
}