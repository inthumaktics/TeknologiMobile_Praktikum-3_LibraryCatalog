import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LibraryPage(),
    );
  }
}

class LibraryPage extends StatelessWidget {

  final List<Map<String, String>> books = [
    {"title": "Atomic Habits", "author": "James Clear", "desc": "Membangun kebiasaan kecil berdampak besar"},
    {"title": "The Subtle Art of Not Giving a F*ck", "author": "Mark Manson", "desc": "Cara hidup santai tanpa overthinking"},
    {"title": "Think and Grow Rich", "author": "Napoleon Hill", "desc": "Mindset menuju kesuksesan"},
    {"title": "Rich Dad Poor Dad", "author": "Robert Kiyosaki", "desc": "Pelajaran finansial penting"},
    {"title": "You Are a Badass", "author": "Jen Sincero", "desc": "Bangun kepercayaan diri"},
    {"title": "Deep Work", "author": "Cal Newport", "desc": "Fokus maksimal tanpa distraksi"},
    {"title": "The 7 Habits of Highly Effective People", "author": "Stephen Covey", "desc": "Kebiasaan orang sukses"},
    {"title": "Start With Why", "author": "Simon Sinek", "desc": "Temukan tujuan hidup"},
    {"title": "Grit", "author": "Angela Duckworth", "desc": "Ketekunan adalah kunci sukses"},
    {"title": "Mindset", "author": "Carol Dweck", "desc": "Growth mindset vs fixed mindset"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF0F6FF),
      appBar: AppBar(
        title: Text("My Library (SELF IMPROVEMENT BOOKS) "),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            padding: EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.08),
                  blurRadius: 8,
                  offset: Offset(0, 3),
                )
              ],
            ),
            child: Row(
              children: [

                // COVER BUKU
                Container(
                  width: 50,
                  height: 70,
                  decoration: BoxDecoration(
                    color: Colors.blue[100],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(Icons.menu_book, color: Colors.blue),
                ),

                SizedBox(width: 12),

                // TEXT
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        books[index]['title']!,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),

                      SizedBox(height: 4),

                      Text(
                        books[index]['author']!,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.blueGrey,
                        ),
                      ),

                      SizedBox(height: 6),

                      Text(
                        books[index]['desc']!,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),

                Icon(Icons.arrow_forward_ios, size: 16, color: Colors.blue),
              ],
            ),
          );
        },
      ),
    );
  }
}