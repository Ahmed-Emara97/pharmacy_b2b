import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('البحث في المخزن', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.indigo,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 1. شريط البحث السريع
            TextField(
              decoration: InputDecoration(
                hintText: 'ابحث عن دواء (بالاسم أو المادة الفعالة أو الباركود)...',
                prefixIcon: const Icon(Icons.search, color: Colors.indigo),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
            const SizedBox(height: 20),

            // 2. قائمة نتائج البحث (الأدوية المتاحة)
            Expanded(
              child: ListView(
                children: [
                  _buildMedicineCard('أوجمنتين 1 جم', 'مضاد حيوي', 'الرصيد: 150 علبة', '120 ج.م'),
                  _buildMedicineCard('كونجستال أقراص', 'علاج برد', 'الرصيد: 300 علبة', '35 ج.م'),
                  _buildMedicineCard('بانادول إكسترا', 'مسكن', 'الرصيد: 50 علبة', '45 ج.م'),
                  _buildMedicineCard('ألفينترن أقراص', 'مضاد للالتهابات', 'الرصيد: 80 علبة', '60 ج.م'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // مكعب مساعد لرسم كارت الدواء في نتيجة البحث
  Widget _buildMedicineCard(String name, String type, String stock, String price) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Colors.indigo,
          child: Icon(Icons.medication, color: Colors.white),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('$type\n$stock'),
        isThreeLine: true,
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(price, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green)),
            const SizedBox(height: 5),
            ElevatedButton(
              onPressed: () {
                print('تمت الإضافة للفاتورة');
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                minimumSize: const Size(60, 30),
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
              ),
              child: const Text('إضافة'),
            ),
          ],
        ),
      ),
    );
  }
}