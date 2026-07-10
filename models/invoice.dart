class Invoice {
  final String id; // كود الفاتورة الفريد (UUID)
  final String clientId; // كود العميل أو المخزن اللي اشترى
  final DateTime invoiceDate; // تاريخ ووقت المبيعات
  final double totalAmount; // الإجمالي قبل الخصم
  final double discountPercentage; // نسبة الخصم الإضافي (مثلاً 5%)
  final double netAmount; // الصافي النهائي المطلوب دفعه
  final String status; // حالة الفاتورة (مثلاً: 'pending', 'paid', 'credit')

  Invoice({
    required this.id,
    required this.clientId,
    required this.invoiceDate,
    required this.totalAmount,
    required this.discountPercentage,
    required this.netAmount,
    required this.status,
  });
}