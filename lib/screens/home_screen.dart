import 'package:flutter/material.dart';
import '../models/user.dart';

class HomeScreen extends StatelessWidget {
  final User user;
  const HomeScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        // ปุ่มย้อนกลับ (Back Button)
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('PROFILE', 
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 2)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Stack(
        children: [
          // ส่วนพื้นหลังไล่ระดับสี (Gradient Background)
          Container(
            height: 350,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF00154F), Color(0xFF005BC5)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(60), 
                bottomRight: Radius.circular(60)
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 30),
                // รูปโปรไฟล์ (Avatar Section)
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    child: CircleAvatar(
                      radius: 70, 
                      backgroundImage: NetworkImage(user.avatar)
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                Text('${user.fname} ${user.lname}', 
                  style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
                const Text('Application Developer', 
                  style: TextStyle(fontSize: 16, color: Colors.white70)),
                
                const SizedBox(height: 30),
                
                // การ์ดข้อมูลโปรไฟล์ (Profile Info Card)
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 25),
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20)],
                    ),
                    child: Column(
                      children: [
                        // แสดงรหัสนักศึกษา
                        _buildInfoRow(Icons.badge, "Student ID", user.id.toString()),
                        const Divider(height: 30),
                        
                        // แสดงชื่อผู้ใช้งาน
                        _buildInfoRow(Icons.alternate_email, "Username", user.username),
                        const Divider(height: 30),
                        
                        // เพิ่มส่วนข้อมูลมหาวิทยาลัย
                        _buildInfoRow(Icons.school, "University", "มหาวิทยาลัยรังสิต"), 
                        
                        const Spacer(),
                        
                        // ส่วนข้อมูลผู้พัฒนาด้านล่าง
                        const Text("DEVELOPED BY", 
                          style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                        const SizedBox(height: 10),
                        const Text("นายปกป้อง ใจรัก", 
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF00154F))),
                        const Text("รหัสนักศึกษา: 6705525", 
                          style: TextStyle(color: Colors.blueGrey, fontSize: 16)),
                        
                        const SizedBox(height: 30),
                        
                        // ปุ่ม Logout
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.logout_rounded),
                            label: const Text("LOGOUT"),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.redAccent,
                              side: const BorderSide(color: Colors.redAccent),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ฟังก์ชันช่วยสร้างแถวข้อมูล (Helper Function)
  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF005BC5), size: 30),
        const SizedBox(width: 20),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
            Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        )
      ],
    );
  }
}