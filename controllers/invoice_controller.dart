import '../models/invoice_item.dart';

class InvoiceController {
  // دي السلة اللي هنرمي فيها الأدوية اللي بتتباع في الفاتورة الحالية
  List<InvoiceItem> currentItems = [];

  // 1. دالة لإضافة دواء جديد للفاتورة
  void addItem(InvoiceItem item) {
    currentItems.add(item);
  }

  // 2. دالة لحساب الإجمالي قبل الخصم
  double calculateTotalAmount() {
    double total = 0.0;
    for (var item in currentItems) {
      total += (item.unitPrice * item.quantity);
    }
    return total;
  }

  // 3. دالة لحساب الصافي بعد تطبيق نسبة خصم (مثلاً 5%)
  double calculateNetAmount(double discountPercentage) {
    double total = calculateTotalAmount();
    double discountValue = total * (discountPercentage / 100);
    return total - discountValue;
  }

  // 4. دالة لتفريغ الفاتورة بعد ما تتحفظ عشان نبدأ فاتورة جديدة
  void clearInvoice() {
    currentItems.clear();
  }
}