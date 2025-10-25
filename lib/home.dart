import 'package:flutter/material.dart';

class home extends StatelessWidget {
  const home({super.key});

  @override
  Widget build(BuildContext context) {
    // Course data list
    final List<Map<String, String>> courses = [
      {
        "title": "Full Stack Web Development with JavaScript (MERN)",
        "image": "assets/mern.jpg",
        "batch": "ব্যাচ ৯৯",
        "hours": "৬ ঘন্টা বাকি",
        "days": "৬ দিন বাকি"
      },
      {
        "title": "Full Stack Web Development with Python, Django & React",
        "image": "assets/python_django.jpg",
        "batch": "ব্যাচ ৬",
        "hours": "৮৩ ঘন্টা বাকি",
        "days": "৪০ দিন বাকি"
      },
      {
        "title": "Full Stack Web Development with ASP.Net Core",
        "image": "assets/aspnet.jpg",
        "batch": "ব্যাচ ৭",
        "hours": "৭৫ ঘন্টা বাকি",
        "days": "৩৯ দিন বাকি"
      },
      {
        "title": "SQA: Manual & Automated Testing",
        "image": "assets/sqa.jpg",
        "batch": "ব্যাচ ২৩",
        "hours": "৫৫ ঘন্টা বাকি",
        "days": "৪৯ দিন বাকি"
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xfff2f2f2),
      appBar: AppBar(
        title: const Text("Courses"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: GridView.builder(
          itemCount: courses.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // two cards per row
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.68,
          ),
          itemBuilder: (context, index) {
            return CourseCard(course: courses[index]);
          },
        ),
      ),
    );
  }
}

class CourseCard extends StatelessWidget {
  final Map<String, String> course;

  const CourseCard({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 4,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image section
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),
            ),
            child: Image.asset(
              course["image"]!,
              height: 90,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          // Info section
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 5,
                  runSpacing: 4,
                  children: [
                    _tag(course["batch"]!),
                    _tag(course["hours"]!),
                    _tag(course["days"]!),
                  ],
                ),
                const SizedBox(height: 8),

                Text(
                  course["title"]!,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xfff2f2f2),
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    onPressed: () {
                      // Add action here (e.g., open details page)
                    },
                    child: const Text(
                      'বিস্তারিত দেখুন →',
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: const Color(0xfff2f2f2),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 10),
      ),
    );
  }
}
