import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../widgets/legend_item.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Header Profil
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Selamat Pagi,', style: TextStyle(fontSize: 14, color: Colors.black54)),
                    Text('Budi', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  ],
                ),
                const CircleAvatar(
                  radius: 20,
                  backgroundImage: NetworkImage('https://ui-avatars.com/api/?name=Budi&background=1B5E20&color=fff'),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // 2. Card Saldo Emerald
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9), // Emerald light
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFFC8E6C9), width: 1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Saldo Saat Ini', style: TextStyle(color: Colors.black54, fontSize: 14)),
                  const SizedBox(height: 4),
                  const Text(
                    'Rp 2.450.000',
                    style: TextStyle(color: Color(0xFF1B5E20), fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildIncomeExpenseBlock(Icons.arrow_downward, 'Income', 'Rp 3.500.000', const Color(0xFF2E7D32)),
                      _buildIncomeExpenseBlock(Icons.arrow_upward, 'Expense', 'Rp 1.050.000', const Color(0xFFC62828)),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // --- 3. PENGELUARAN BULAN INI (PIE CHART) ---

            const Text(
              'Pengeluaran Bulan Ini',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
            ),

            const SizedBox(height: 12),

            Container(
              height: 180,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE0E0E0)),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: PieChart(
                      PieChartData(
                        sectionsSpace: 2,
                        centerSpaceRadius: 35,
                        sections:[
                          PieChartSectionData(
                            color: const Color(0xFF1B5E20),
                            value: 40,
                            title: '40%',
                            radius: 20,
                            titleStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                          PieChartSectionData(
                            color: const Color(0xFF4CAF50), // Hijau standar
                            value: 25,
                            title: '25%',
                            radius: 20,
                            titleStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                          PieChartSectionData(
                            color: const Color(0xFFA5D6A7), // Hijau muda
                            value: 35,
                            title: '35%',
                            radius: 20,
                            titleStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black87),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const Expanded(
                    flex: 1,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        LegendItem(color: Color(0xFF1B5E20), text: 'Makan'),
                        SizedBox(height: 8),
                        LegendItem(color: Color(0xFF4CAF50), text: 'Transport'),
                        SizedBox(height: 8),
                        LegendItem(color: Color(0xFFA5D6A7), text: 'Lainnya'),                      
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Text(
              'Transaksi Terakhir',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
            ),

            const SizedBox(height: 8),

            Card(
              color: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                side: const BorderSide(color: Color(0xFFE0E0E0)),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const ListTile(
                leading: CircleAvatar(
                  backgroundColor: Color(0xFFFFEBEE),
                  child: Icon(Icons.restaurant, color: Color(0xFFC62828)),
                ),
                title: Text(
                  'Makan Siang',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('Hari ini, 12:30'),

                trailing: Text(
                  '-Rp 25.000',
                  style: TextStyle(
                          color: Color(0xFFC62828), // Warna merah
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Komponen kecil untuk teks Income / Expense di dalam card
  Widget _buildIncomeExpenseBlock(IconData icon, String label, String amount, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(width: 4),
            Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
          ],
        ),
        const SizedBox(height: 4),
        Text(amount, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      ],
    );
  }
}

