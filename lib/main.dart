import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(const DormMateApp());
}

// ==========================================
// 1. Theme & Colors
// ==========================================
class DormMateApp extends StatelessWidget {
  const DormMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DormMate',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF3F4F6),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1E293B),
          primary: const Color(0xFF1E293B),
          secondary: const Color(0xFFF97316),
        ),
        textTheme: GoogleFonts.sarabunTextTheme(Theme.of(context).textTheme),
        useMaterial3: true,
      ),
      // 🟢 จุดที่ 1: เปลี่ยนให้เปิดมาเจอหน้า Admin เลย
      home: const AdminMainScreen(),
    );
  }
}

// ==========================================
// 2. หน้า Login
// ==========================================
class LoginRoleScreen extends StatelessWidget {
  const LoginRoleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 96, height: 96,
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5))],
                ),
                child: const Center(child: FaIcon(FontAwesomeIcons.building, color: Colors.white, size: 40)),
              ),
              const SizedBox(height: 16),
              const Text('DormMate', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
              const Text('จัดการหอพักง่าย ครบ จบในแอปเดียว', style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 40),

              // ไปหน้าผู้เช่า
              _buildRoleButton(
                icon: FontAwesomeIcons.user, title: 'ผู้เช่า (Tenant)', subtitle: 'สำหรับลูกบ้าน ดูบิล แจ้งซ่อม',
                onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const TenantMainScreen())),
              ),
              const SizedBox(height: 16),
              
              // ไปหน้าเจ้าของหอ
              _buildRoleButton(
                icon: FontAwesomeIcons.userTie, title: 'เจ้าของหอ (Admin)', subtitle: 'สำหรับเจ้าของ จดมิเตอร์ ดูรายรับ',
                onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const AdminMainScreen())),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoleButton({required IconData icon, required String title, required String subtitle, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white, border: Border.all(color: Colors.grey.shade300, width: 2), borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 48, height: 48,
              decoration: const BoxDecoration(color: Color(0xFFF1F5F9), shape: BoxShape.circle),
              child: Center(child: FaIcon(icon, color: Color(0xFF1E293B), size: 20)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1E293B))),
                  Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 3. ฝั่งผู้เช่า: โครงสร้างหลัก & เมนู
// ==========================================
class TenantMainScreen extends StatefulWidget {
  const TenantMainScreen({super.key});

  @override
  State<TenantMainScreen> createState() => _TenantMainScreenState();
}

class _TenantMainScreenState extends State<TenantMainScreen> {
  int _selectedIndex = 0;
  final List<Widget> _pages = [
    const TenantHomeScreen(),
    const TenantBillScreen(),
    const TenantMaintenanceScreen(),
    const TenantProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFFF97316),
        unselectedItemColor: Colors.grey.shade400,
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: FaIcon(FontAwesomeIcons.house), label: 'หน้าหลัก'),
          BottomNavigationBarItem(icon: FaIcon(FontAwesomeIcons.fileInvoiceDollar), label: 'บิล'),
          BottomNavigationBarItem(icon: FaIcon(FontAwesomeIcons.screwdriverWrench), label: 'แจ้งซ่อม'),
          BottomNavigationBarItem(icon: FaIcon(FontAwesomeIcons.user), label: 'ฉัน'),
        ],
      ),
    );
  }
}

// หน้า Home ผู้เช่า
class TenantHomeScreen extends StatelessWidget { const TenantHomeScreen({super.key}); @override Widget build(BuildContext context) { return SafeArea(child: SingleChildScrollView(child: Column(children: [Container(padding: const EdgeInsets.all(24), decoration: const BoxDecoration(color: Color(0xFF1E293B), borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30))), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('DormMate', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)), Text('ห้อง 302 | คุณมีนา', style: TextStyle(color: Colors.white70, fontSize: 14))],), CircleAvatar(backgroundColor: Colors.white24, child: IconButton(icon: const FaIcon(FontAwesomeIcons.bell, color: Colors.white, size: 20), onPressed: () {}))],), const SizedBox(height: 30), const Text('ยอดชำระเดือนนี้ (ธ.ค.)', style: TextStyle(color: Colors.white70, fontSize: 14)), const Text('฿4,500.00', style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold)), const SizedBox(height: 20), Row(children: [Expanded(child: ElevatedButton.icon(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFF97316), foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))), icon: const FaIcon(FontAwesomeIcons.qrcode, size: 16), label: const Text('จ่ายเงิน', style: TextStyle(fontWeight: FontWeight.bold)))), const SizedBox(width: 12), Expanded(child: OutlinedButton(onPressed: () {}, style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white54), padding: const EdgeInsets.symmetric(vertical: 12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))), child: const Text('ดูรายละเอียด')))])])), Padding(padding: const EdgeInsets.all(24), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('ประกาศจากหอพัก', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))), const SizedBox(height: 12), Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: const Border(left: BorderSide(color: Color(0xFFF97316), width: 4)), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('แจ้งตัดไฟเพื่อซ่อมบำรุง', style: TextStyle(fontWeight: FontWeight.bold)), Text('วันนี้', style: TextStyle(color: Colors.grey, fontSize: 12))],), SizedBox(height: 8), Text('จะมีการตัดไฟในวันที่ 25 ธ.ค. เวลา 10:00 - 12:00 น. ขออภัยในความไม่สะดวก', style: TextStyle(color: Colors.black54, fontSize: 12))])), const SizedBox(height: 24), const Text('เมนูด่วน', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))), const SizedBox(height: 16), Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [_buildQuickMenu(icon: FontAwesomeIcons.screwdriverWrench, color: Colors.orange, title: 'แจ้งซ่อม'), _buildQuickMenu(icon: FontAwesomeIcons.box, color: Colors.blue, title: 'พัสดุ (1)'), _buildQuickMenu(icon: FontAwesomeIcons.fileContract, color: Colors.green, title: 'สัญญา'), _buildQuickMenu(icon: FontAwesomeIcons.phone, color: Colors.purple, title: 'ติดต่อ')])]))]))); } Widget _buildQuickMenu({required IconData icon, required Color color, required String title}) { return Column(children: [Container(width: 60, height: 60, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]), child: Center(child: FaIcon(icon, color: color, size: 24))), const SizedBox(height: 8), Text(title, style: const TextStyle(fontSize: 12, color: Colors.black87, fontWeight: FontWeight.bold))]); } }

// หน้าบิลผู้เช่า
class TenantBillScreen extends StatelessWidget { const TenantBillScreen({super.key}); @override Widget build(BuildContext context) { return Scaffold(appBar: AppBar(title: const Text('รายละเอียดบิล', style: TextStyle(fontWeight: FontWeight.bold)), backgroundColor: const Color(0xFFF3F4F6), elevation: 0), body: SingleChildScrollView(padding: const EdgeInsets.all(24), child: Column(children: [Container(decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]), padding: const EdgeInsets.all(24), child: Column(children: [_buildBillRow('ค่าเช่าห้อง (Room Rent)', '3,500.00'), _buildBillRow('ค่าไฟ (120 หน่วย)', '840.00'), _buildBillRow('ค่าน้ำ (เหมาจ่าย)', '100.00'), _buildBillRow('ค่าส่วนกลาง', '60.00'), const Divider(height: 30, thickness: 1, color: Colors.grey), Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('ยอดรวมสุทธิ', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))), Text('฿4,500.00', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.secondary))])])), const SizedBox(height: 24), Container(width: double.infinity, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]), padding: const EdgeInsets.all(24), child: Column(children: [const Text('สแกน QR เพื่อชำระเงิน', style: TextStyle(color: Colors.grey)), const SizedBox(height: 16), Container(width: 200, height: 200, color: Colors.grey.shade200, child: const Center(child: FaIcon(FontAwesomeIcons.qrcode, size: 80, color: Colors.grey))), const SizedBox(height: 24), SizedBox(width: double.infinity, child: ElevatedButton.icon(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1E293B), foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))), icon: const FaIcon(FontAwesomeIcons.upload, size: 16), label: const Text('แนบสลิปโอนเงิน', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16))))]))]))); } Widget _buildBillRow(String title, String amount) { return Padding(padding: const EdgeInsets.only(bottom: 12.0), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(title, style: const TextStyle(color: Colors.black54)), Text(amount, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1E293B)))])); } }

// หน้าแจ้งซ่อมผู้เช่า
class TenantMaintenanceScreen extends StatelessWidget { const TenantMaintenanceScreen({super.key}); @override Widget build(BuildContext context) { return Scaffold(appBar: AppBar(title: const Text('แจ้งซ่อม', style: TextStyle(fontWeight: FontWeight.bold)), backgroundColor: const Color(0xFFF3F4F6), elevation: 0, actions: [IconButton(icon: const FaIcon(FontAwesomeIcons.plus, color: Color(0xFFF97316)), onPressed: () {})]), body: ListView(padding: const EdgeInsets.all(24), children: [const Text('กำลังดำเนินการ', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey)), const SizedBox(height: 12), Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: const Border(left: BorderSide(color: Colors.amber, width: 4)), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('แอร์ไม่เย็น', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1E293B))), Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: Colors.amber.shade100, borderRadius: BorderRadius.circular(8)), child: const Text('รอช่างเข้าดู', style: TextStyle(color: Colors.amber, fontSize: 10, fontWeight: FontWeight.bold)))]), const SizedBox(height: 8), const Text('แอร์มีแต่ลมออกมา ไม่มีไอเย็น เปิดทิ้งไว้ 1 ชม. แล้ว', style: TextStyle(color: Colors.grey, fontSize: 12)), const SizedBox(height: 8), const Row(children: [FaIcon(FontAwesomeIcons.clock, size: 12, color: Colors.grey), SizedBox(width: 4), Text('แจ้งเมื่อ: 24 ธ.ค. 09:30', style: TextStyle(color: Colors.grey, fontSize: 12))])])), const SizedBox(height: 30), const Text('ประวัติการแจ้ง', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey)), const SizedBox(height: 12), Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('ก๊อกน้ำรั่ว', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey, decoration: TextDecoration.lineThrough)), SizedBox(height: 4), Text('ห้องน้ำ ก๊อกอ่างล้างหน้า', style: TextStyle(color: Colors.grey, fontSize: 12))]), Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: Colors.green.shade100, borderRadius: BorderRadius.circular(8)), child: const Text('เสร็จสิ้น', style: TextStyle(color: Colors.green, fontSize: 10, fontWeight: FontWeight.bold)))]))])); } }

// ----------------------------------------------------
// 4. หน้าโปรไฟล์ (Tenant Profile)
// ----------------------------------------------------
class TenantProfileScreen extends StatelessWidget {
  const TenantProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ข้อมูลส่วนตัว', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFF3F4F6),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]),
              child: Column(
                children: [
                  CircleAvatar(radius: 40, backgroundColor: Colors.orange.shade100, child: const FaIcon(FontAwesomeIcons.userLarge, size: 40, color: Colors.orange)),
                  const SizedBox(height: 16),
                  const Text('คุณมีนา ใจดี', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
                  const Text('ห้อง 302 | อาคาร A', style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(color: Colors.green.shade100, borderRadius: BorderRadius.circular(20)),
                    child: const Text('สถานะ: ผู้เช่าปกติ', style: TextStyle(color: Colors.green, fontSize: 12, fontWeight: FontWeight.bold)),
                  )
                ],
              ),
            ),
            const SizedBox(height: 24),

            Container(
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]),
              child: Column(
                children: [
                  _buildListTile(icon: FontAwesomeIcons.penToSquare, color: Colors.blue, title: 'แก้ไขข้อมูลส่วนตัว'),
                  const Divider(height: 1),
                  _buildListTile(icon: FontAwesomeIcons.fileContract, color: Colors.purple, title: 'สัญญาเช่า'),
                  const Divider(height: 1),
                  _buildListTile(icon: FontAwesomeIcons.lock, color: Colors.orange, title: 'เปลี่ยนรหัสผ่าน'),
                ],
              ),
            ),
            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context, 
                    MaterialPageRoute(builder: (context) => const LoginRoleScreen()), 
                    (route) => false,
                  );
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: const BorderSide(color: Colors.red),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('ออกจากระบบ', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildListTile({required IconData icon, required Color color, required String title}) {
    return ListTile(
      leading: Container(
        width: 36, height: 36,
        decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
        child: Center(child: FaIcon(icon, color: color, size: 16)),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1E293B), fontSize: 14)),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: () {},
    );
  }
}

// ==========================================
// 5. ฝั่งเจ้าของหอ (Admin Main Screen)
// ==========================================
class AdminMainScreen extends StatefulWidget {
  const AdminMainScreen({super.key});

  @override
  State<AdminMainScreen> createState() => _AdminMainScreenState();
}

class _AdminMainScreenState extends State<AdminMainScreen> {
  // 🟢 จุดที่ 2: เปลี่ยนค่าเริ่มต้นให้เป็นแท็บที่ 3 (จัดการห้องพัก = index 2)
  int _selectedIndex = 2; 
  
  final List<Widget> _pages = [
    const AdminHomeScreen(),
    const AdminMeterScreen(),
    const AdminRoomsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF1E293B), 
        unselectedItemColor: Colors.grey.shade400,
        currentIndex: _selectedIndex,
        onTap: (index) {
          if (index == 3) {
            Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const LoginRoleScreen()), (route) => false);
          } else {
            setState(() => _selectedIndex = index);
          }
        },
        items: const [
          BottomNavigationBarItem(icon: FaIcon(FontAwesomeIcons.chartPie), label: 'ภาพรวม'),
          BottomNavigationBarItem(icon: FaIcon(FontAwesomeIcons.bolt), label: 'จดมิเตอร์'),
          BottomNavigationBarItem(icon: FaIcon(FontAwesomeIcons.doorClosed), label: 'ห้องพัก'),
          BottomNavigationBarItem(icon: FaIcon(FontAwesomeIcons.rightFromBracket), label: 'ออก'),
        ],
      ),
    );
  }
}

// ==========================================
// 6. หน้า Dashboard (Admin Home)
// ==========================================
class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ภาพรวม (Admin)', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
        backgroundColor: const Color(0xFFF3F4F6),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: _buildStatCard(icon: FontAwesomeIcons.doorOpen, color: Colors.blue, title: 'สถานะห้อง', value: '28/30', subValue: 'ว่าง 2')),
                const SizedBox(width: 16),
                Expanded(child: _buildStatCard(icon: FontAwesomeIcons.coins, color: Colors.green, title: 'รายรับเดือนนี้', value: '฿98k', subValue: '/ 120k')),
              ],
            ),
            const SizedBox(height: 24),
            
            const Text('จัดการด่วน', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]),
              child: Row(
                children: [
                  Expanded(child: _buildAdminQuickMenu(icon: FontAwesomeIcons.bolt, color: Colors.orange, title: 'จดมิเตอร์')),
                  Container(width: 1, height: 40, color: Colors.grey.shade200),
                  Expanded(child: _buildAdminQuickMenu(icon: FontAwesomeIcons.fileInvoice, color: Colors.blue, title: 'ออกบิล')),
                  Container(width: 1, height: 40, color: Colors.grey.shade200),
                  Expanded(child: _buildAdminQuickMenu(icon: FontAwesomeIcons.bullhorn, color: Colors.red, title: 'ประกาศ')),
                ],
              ),
            ),
            const SizedBox(height: 32),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('งานที่ต้องทำ', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
                Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2), decoration: BoxDecoration(color: Colors.red.shade100, borderRadius: BorderRadius.circular(10)), child: const Text('2', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)))
              ],
            ),
            const SizedBox(height: 12),
            _buildPendingTask(title: 'แจ้งซ่อม: แอร์ไม่เย็น (ห้อง 302)', subtitle: 'แจ้งเมื่อ 24 ธ.ค.', borderColor: Colors.orange),
            const SizedBox(height: 12),
            _buildPendingTask(title: 'ตรวจสอบสลิป (ห้อง 102)', subtitle: 'ยอด 4,500 บาท', borderColor: Colors.blue),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard({required IconData icon, required Color color, required String title, required String value, required String subValue}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(width: 36, height: 36, decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)), child: Center(child: FaIcon(icon, color: color, size: 16))),
          const SizedBox(height: 12),
          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
              const SizedBox(width: 4),
              Text(subValue, style: const TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildAdminQuickMenu({required IconData icon, required Color color, required String title}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        children: [
          FaIcon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildPendingTask({required String title, required String subtitle, required Color borderColor}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(16),
        border: Border(left: BorderSide(color: borderColor, width: 4)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1E293B), fontSize: 14)),
            const SizedBox(height: 4),
            Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          ]),
          ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: Colors.grey.shade100, foregroundColor: Colors.black, elevation: 0), child: const Text('ดู'))
        ],
      ),
    );
  }
}

// ==========================================
// 7. หน้าจดมิเตอร์ (Admin Meter)
// ==========================================
class AdminMeterScreen extends StatelessWidget {
  const AdminMeterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('จดมิเตอร์', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1E293B))), backgroundColor: const Color(0xFFF3F4F6), elevation: 0),
      body: ListView.builder(
        padding: const EdgeInsets.all(24),
        itemCount: 3,
        itemBuilder: (context, index) {
          int roomNum = 101 + index;
          return Container(
            margin: const EdgeInsets.only(bottom: 16), padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]),
            child: Column(
              children: [
                Row(
                  children: [
                    CircleAvatar(backgroundColor: Colors.green.shade100, child: Text('$roomNum', style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 12))),
                    const SizedBox(width: 12),
                    const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('คุณมีนา ใจดี', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14))])),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: TextField(decoration: InputDecoration(labelText: 'มิเตอร์ไฟ', hintText: 'ครั้งก่อน 1200', border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)), isDense: true))),
                    const SizedBox(width: 16),
                    Expanded(child: TextField(decoration: InputDecoration(labelText: 'มิเตอร์น้ำ', hintText: 'ครั้งก่อน 450', border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)), isDense: true))),
                  ],
                )
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(onPressed: () {}, backgroundColor: const Color(0xFF1E293B), icon: const Icon(Icons.save, color: Colors.white), label: const Text('บันทึก & คำนวณ', style: TextStyle(color: Colors.white))),
    );
  }
}

// ==========================================
// 8. หน้าจัดการห้อง (Admin Rooms)
// ==========================================
class AdminRoomsScreen extends StatelessWidget {
  const AdminRoomsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('จัดการห้องพัก', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1E293B))), backgroundColor: const Color(0xFFF3F4F6), elevation: 0),
      body: GridView.builder(
        padding: const EdgeInsets.all(24),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 16, mainAxisSpacing: 16, childAspectRatio: 1.2),
        itemCount: 6,
        itemBuilder: (context, index) {
          bool isOccupied = index % 3 != 0; // จำลองว่าบางห้องว่าง
          return Container(
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: isOccupied ? Colors.transparent : Colors.grey.shade300, style: isOccupied ? BorderStyle.none : BorderStyle.solid), boxShadow: isOccupied ? [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)] : []),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('10${index + 1}', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: isOccupied ? Colors.green.shade100 : Colors.grey.shade200, borderRadius: BorderRadius.circular(12)),
                  child: Text(isOccupied ? 'มีผู้เช่า' : 'ว่าง', style: TextStyle(color: isOccupied ? Colors.green : Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}