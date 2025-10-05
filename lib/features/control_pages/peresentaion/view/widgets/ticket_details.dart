import 'package:flutter/material.dart';

class TicketDetailsSection extends StatefulWidget {
  const TicketDetailsSection({super.key});

  @override
  State<TicketDetailsSection> createState() => _TicketDetailsSectionState();
}

class _TicketDetailsSectionState extends State<TicketDetailsSection> {
  String _status = "تم الحل";
  final TextEditingController _notesCtrl = TextEditingController();

  final List<String> _statusOptions = [
    'مفتوحة',
    'قيد المعالجة',
    'تم الحل',
    'مغلقة',
  ];

  Widget _buildBadge(String text, Color color, {IconData? icon}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      margin: const EdgeInsets.only(left: 8, bottom: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) Icon(icon, size: 16, color: color),
          if (icon != null) const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(color: color, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade200,
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // الحالة + العنوان
            Row(
              children: [
                _buildBadge("تم الحل", Colors.green, icon: Icons.check_circle),
                const Spacer(),
                const Text(
                  "تفاصيل التذكرة",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // الأولوية - الفئة - الاسم - التاريخ
            Wrap(
              alignment: WrapAlignment.start,
              children: [
                _buildBadge(
                  "الأولوية: محددة",
                  Colors.orange,
                  icon: Icons.priority_high,
                ),
                _buildBadge(
                  "الفئة: technical",
                  Colors.blue,
                  icon: Icons.label_outline,
                ),
                _buildBadge(
                  "الاسم: يوسف حمدي",
                  Colors.grey,
                  icon: Icons.person,
                ),
                _buildBadge(
                  "تاريخ: 2025/05/15",
                  Colors.grey,
                  icon: Icons.calendar_today,
                ),
              ],
            ),
            const Divider(height: 30),

            // تغيير الحالة
            const Text(
              "تغيير الحالة",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            DropdownButtonFormField<String>(
              value: _status,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey[50],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              items:
                  _statusOptions
                      .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                      .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _status = v);
              },
            ),
            const SizedBox(height: 14),

            // ملاحظات الإدارة
            const Text(
              "ملاحظات الإدارة",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            TextFormField(
              controller: _notesCtrl,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "اكتب ملاحظاتك...",
                filled: true,
                fillColor: Colors.grey[50],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 18),

            // الأزرار
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton.icon(
                  onPressed: () {
                    _notesCtrl.clear();
                  },
                  icon: const Icon(Icons.refresh, size: 18),
                  label: const Text("إلغاء التغييرات"),
                ),
                const SizedBox(width: 10),
                ElevatedButton.icon(
                  onPressed: () {
                    debugPrint("حفظ الحالة: $_status");
                    debugPrint("الملاحظات: ${_notesCtrl.text}");
                  },
                  icon: const Icon(Icons.save,color: Colors.white,),
                  label: const Text(
                    'حفظ',
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
