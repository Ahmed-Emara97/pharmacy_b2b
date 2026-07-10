class DatabaseHelper {
  // دالة لتهيئة قاعدة البيانات أول ما البرنامج يفتح
  void initDatabase() {
    print('تم تشغيل وتجهيز قاعدة البيانات المحلية بنجاح!');
  }

  // دالة لحفظ الفاتورة الجديدة في الذاكرة
  void saveNewInvoice(String clientId, double netAmount) {
    // هنا هيتكتب كود الحفظ الفعلي بعد ما فلوتر يشتغل
    print('تم حفظ فاتورة العميل $clientId بصافي مبلغ $netAmount ج.م');
  }

  // دالة لخصم الكمية من رصيد المخزن بعد البيع مباشرة
  void deductFromStock(String batchId, int quantitySold) {
    // السيستم هيدور على التشغيلة دي ويخصم منها الكمية اللي اتباعت
    print('تم خصم عدد $quantitySold علبة من التشغيلة رقم $batchId');
  }
}