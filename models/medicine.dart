class Medicine {
  final String id; // كود الصنف (UUID)
  final String name; // اسم الدواء
  final String activeIngredient; // المادة الفعالة
  final String barcode; // الباركود
  final String companyName; // اسم الشركة

  // الـ Constructor: ده اللي بيجبر السيستم يسأل عن البيانات دي لما نيجي نضيف دواء جديد
  Medicine({
    required this.id,
    required this.name,
    required this.activeIngredient,
    required this.barcode,
    required this.companyName,
  });
}