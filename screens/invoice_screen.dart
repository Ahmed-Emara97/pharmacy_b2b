import 'package:flutter/material.dart';

// void main() {
//   runApp(const MaterialApp(
//     debugShowCheckedModeBanner: false,
//     home: InvoiceScreen(),
//   ));
// }

class InvoiceScreen extends StatelessWidget {
  const InvoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إنشاء فاتورة جديدة', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.indigo,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // بيانات العميل والتاريخ
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('العميل: صيدلية الأمل', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('التاريخ: 10/7/2026', style: TextStyle(fontSize: 16)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            
            // زرار إضافة صنف
            ElevatedButton.icon(
              onPressed: () {
                print('فتح شاشة البحث عن الأدوية');
              },
              icon: const Icon(Icons.search),
              label: const Text('البحث وإضافة صنف (دواء)'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
            const SizedBox(height: 20),

            // قائمة الأصناف اللي نزلت في الفاتورة
            Expanded(
              child: ListView(
                children: [
                  _buildInvoiceItem('أوجمنتين 1 جم', 'كمية: 5', '120 ج.م'),
                  _buildInvoiceItem('كونجستال أقراص', 'كمية: 10', '35 ج.م'),
                  _buildInvoiceItem('بانادول إكسترا', 'كمية: 3', '45 ج.م'),
                ],
              ),
            ),

            // الإجمالي وزرار الحفظ
            const Divider(thickness: 2),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('الإجمالي:', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                Text('1085 ج.م', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.green)),
              ],
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('حفظ واعتماد الفاتورة', style: TextStyle(fontSize: 20, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  // مكعب مساعد لرسم سطر الدواء في الفاتورة
  Widget _buildInvoiceItem(String name, String qty, String price) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: ListTile(
        leading: const Icon(Icons.medical_services, color: Colors.indigo),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(qty),
        trailing: Text(price, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ),
    );
  }
}