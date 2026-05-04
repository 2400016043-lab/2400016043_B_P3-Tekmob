import 'package:flutter/material.dart';
import '../widgets/classroom_card.dart';
import '../models/classroom_item.dart';

class ClassroomPage extends StatelessWidget {
  const ClassroomPage({super.key});

  @override
  Widget build(BuildContext context) {
    // ===== DATA =====
    final titles = [
      "Assignment 1",
      "Assignment 2",
      "Quiz 1",
      "Quiz Review",
      "Mini Project",
      "Project Reminder",
      "Material 1",
      "Material 2",
      "Discussion",
      "Practice Task",
      "Final Project",
      "Evaluation",
    ];

    final descs = [
      "Kerjakan layout Flutter dan kumpulkan tepat waktu.",
      "Tambahkan styling dan gunakan Expanded.",
      "Pelajari kembali Row dan Column.",
      "Diskusi soal-soal quiz sebelumnya.",
      "Buat tampilan list seperti Google Classroom.",
      "Lengkapi semua komponen UI.",
      "Baca materi tentang ListView.",
      "Pelajari tentang styling dan decoration.",
      "Ikuti diskusi kelas minggu ini.",
      "Latihan membuat layout responsive.",
      "Buat aplikasi Flutter sederhana.",
      "Evaluasi hasil praktikum minggu ini.",
    ];

    final List<ClassroomItem> items = List.generate(
      12,
      (index) => ClassroomItem(
        title: titles[index],
        desc: descs[index],
        time: index % 2 == 0 ? "Due tomorrow" : "Posted today",
        letter: titles[index][0],
      ),
    );

    final colors = [
      Colors.grey,
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.red,
    ];

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.grey[200],

        appBar: AppBar(
          backgroundColor: Colors.green,
          title: const Text("Flutter Classroom"),
          bottom: const TabBar(
            tabs: [
              Tab(text: "Stream"),
              Tab(text: "Classwork"),
              Tab(text: "People"),
            ],
          ),
        ),

        body: TabBarView(
          children: [

            Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  color: Colors.green,
                  child: const Text(
                    "Praktikum 3\nRow, Column, Expanded, dan Card dibuat seperti stream kelas.",
                    style: TextStyle(color: Colors.white),
                  ),
                ),

                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (index == 0)
                            const Text(
                              "Up next",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          if (index == 0) const SizedBox(height: 12),

                          ClassroomCard(
                            item: items[index],
                            color: colors[index % colors.length],
                          ),
                        ],
                      );
                    },
                  ),
                )
              ],
            ),


            ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                ListTile(
                  leading: Icon(Icons.assignment),
                  title: Text("Assignment List"),
                  subtitle: Text("Daftar tugas yang harus dikerjakan"),
                ),
                ListTile(
                  leading: Icon(Icons.quiz),
                  title: Text("Quiz"),
                  subtitle: Text("Kumpulan quiz yang tersedia"),
                ),
                ListTile(
                  leading: Icon(Icons.book),
                  title: Text("Materials"),
                  subtitle: Text("Materi pembelajaran"),
                ),
              ],
            ),

            ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                ListTile(
                  leading: CircleAvatar(child: Text("R")),
                  title: Text("Riza"),
                ),
                ListTile(
                  leading: CircleAvatar(child: Text("B")),
                  title: Text("Hanipeh"),
                ),
                ListTile(
                  leading: CircleAvatar(child: Text("S")),
                  title: Text("Rizky"),
                ),
                ListTile(
                  leading: CircleAvatar(child: Text("A")),
                  title: Text("Nesa"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}