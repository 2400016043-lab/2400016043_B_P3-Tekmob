import 'package:flutter/material.dart';
import '../models/classroom_item.dart';
import '../pages/detail_page.dart';

class ClassroomCard extends StatelessWidget {
  final ClassroomItem item;
  final Color color;

  const ClassroomCard({
    super.key,
    required this.item,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailPage(item: item),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(2, 3),
            )
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: color,
              child: Text(
                item.letter,
                style: const TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        item.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        item.time,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(item.desc),
                  const SizedBox(height: 10),

                  Row(
                    children: const [
                      Icon(Icons.assignment, size: 18),
                      SizedBox(width: 5),
                      Text("View task"),
                      SizedBox(width: 20),
                      Icon(Icons.comment, size: 18),
                      SizedBox(width: 5),
                      Text("Comment"),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}