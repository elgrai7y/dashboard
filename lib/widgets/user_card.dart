import 'package:dashboard/constants/font_size.dart';
import 'package:flutter/material.dart';

class UserCard extends StatelessWidget {
  final String name;
  final String username;
  final String email;
  final String phone;
  final String date;
  final String status;
  final String role;

  final VoidCallback? onDelete;
  final VoidCallback? onEdit;
  final VoidCallback? onStar;
  final VoidCallback? onView;

  const UserCard({
    super.key,
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
    required this.date,
    required this.status,
    required this.role,
    this.onDelete,
    this.onEdit,
    this.onStar,
    this.onView,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl, // 🔹 الاتجاه من اليمين لليسار
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 الصف العلوي (الاسم + الحالة + اللوجو)
              Row(
                children: [
                  // الصورة (Avatar دائري)
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: Colors.purple,
                    child: Text(
                      name[0],
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: sub_heading_2,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // الاسم + اليوزرنيم
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: body1,
                          ),
                        ),
                        Text(
                          username,
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  // حالة و Role
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green[100],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          status,
                          style: const TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blue[100],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          role,
                          style: const TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // 🔹 بيانات المستخدم
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.email, size: 18, color: Colors.grey),
                  const SizedBox(width: 6),
                  Text(email),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(Icons.phone, size: 18, color: Colors.grey),
                  const SizedBox(width: 6),
                  Text(phone),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(
                    Icons.calendar_today,
                    size: 18,
                    color: Colors.grey,
                  ),
                  const SizedBox(width: 6),
                  Text(date),
                ],
              ),

              const SizedBox(height: 12),
              const Divider(),

              // 🔹 أزرار الأكشن
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  IconButton(
                    onPressed: onDelete,
                    icon: const Icon(Icons.delete, color: Colors.red),
                  ),
                  IconButton(
                    onPressed: onEdit,
                    icon: const Icon(Icons.edit, color: Colors.green),
                  ),
                  IconButton(
                    onPressed: onStar,
                    icon: const Icon(
                      Icons.person_add_outlined,
                      color: Colors.orange,
                    ),
                  ),
                  IconButton(
                    onPressed: onView,
                    icon: const Icon(Icons.visibility, color: Colors.blue),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
