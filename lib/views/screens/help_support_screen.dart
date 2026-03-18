import 'package:flutter/material.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Trợ giúp & Hỗ trợ"),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ===== HEADER =====
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? [const Color(0xFF1B5E20), const Color(0xFF004D40)]
                    : [const Color(0xFF2E7D32), const Color(0xFF00897B)],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF2E7D32).withOpacity(0.25),
                  blurRadius: 15,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.support_agent, size: 36, color: Colors.white),
                ),
                const SizedBox(height: 12),
                const Text(
                  "Trung tâm Hỗ trợ",
                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(
                  "Câu trả lời cho các câu hỏi thường gặp",
                  style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // ===== FAQ =====
          _buildHelpSection(
            context,
            icon: Icons.add_a_photo,
            title: "Cách upload hình ảnh món ăn",
            content:
                "1. Vào tab \"Kho món\" ở thanh điều hướng phía dưới.\n"
                "2. Bấm nút \"Thêm món\".\n"
                "3. Bấm vào khung hình ảnh lớn ở đầu trang.\n"
                "4. Chọn ảnh từ thư viện ảnh trên điện thoại.\n"
                "5. Điền thông tin và bấm \"Lưu\".\n\n"
                "💡 Mẹo: Chụp ảnh trong ánh sáng tốt để món ăn trông hấp dẫn hơn!",
          ),
          _buildHelpSection(
            context,
            icon: Icons.post_add,
            title: "Cách thêm công thức mới",
            content:
                "1. Vào tab \"Kho món\".\n"
                "2. Bấm nút \"Thêm món\" (nút xanh).\n"
                "3. Điền đầy đủ: ảnh, tên, thời gian, mô tả, phân loại.\n"
                "4. Bấm \"Lưu\" để hoàn tất.\n\n"
                "Món ăn sẽ xuất hiện trong Kho món và trên Feed!",
          ),
          _buildHelpSection(
            context,
            icon: Icons.search,
            title: "Cách tìm kiếm món ăn",
            content:
                "🔍 Tìm theo tên: Bấm thanh tìm kiếm trên trang Feed.\n\n"
                "📂 Lọc danh mục: Cuộn đến phần \"Danh mục\" trên Feed, bấm chip (VD: Món xào, Đồ uống...).\n\n"
                "Bấm \"Tất cả\" để xem lại toàn bộ.",
          ),
          _buildHelpSection(
            context,
            icon: Icons.dark_mode,
            title: "Cách sử dụng chế độ tối",
            content:
                "1. Vào tab \"Kho món\" → Bấm ⚙️ Cài đặt.\n"
                "2. Bật/tắt \"Chế độ nền tối\".\n\n"
                "Giúp giảm mỏi mắt khi dùng vào ban đêm.",
          ),
          _buildHelpSection(
            context,
            icon: Icons.delete_outline,
            title: "Cách xóa món ăn",
            content:
                "1. Vào tab \"Kho món\".\n"
                "2. Bấm biểu tượng thùng rác bên phải.\n"
                "3. Xác nhận \"Xóa\".\n\n"
                "⚠️ Bạn chỉ xóa được món do chính bạn đăng.",
          ),
          _buildHelpSection(
            context,
            icon: Icons.email_outlined,
            title: "Liên hệ hỗ trợ",
            content:
                "📧 Email: support@bloggerfoodie.com\n"
                "📱 Hotline: 1900-xxxx-xx\n"
                "🌐 Website: www.bloggerfoodie.com\n\n"
                "Phản hồi trong vòng 24 giờ!",
          ),

          const SizedBox(height: 16),
          Center(
            child: Text(
              "Blogger Foodie v1.0.0",
              style: TextStyle(color: Colors.grey.shade400, fontSize: 12),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildHelpSection(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String content,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isDark ? Colors.white.withOpacity(0.06) : Colors.grey.shade200,
          ),
        ),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          shape: const Border(),
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF2E7D32).withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: const Color(0xFF2E7D32), size: 20),
          ),
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E1E1E) : Colors.grey.shade50,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                content,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.6,
                  color: isDark ? Colors.grey.shade300 : Colors.grey.shade700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
