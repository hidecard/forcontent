import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Course',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
      ),
      home: const CourseDetailsScreen(),
    );
  }
}

class CourseDetailsScreen extends StatelessWidget {
  const CourseDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isTablet = screenWidth > 600;

    final bannerHeight = isTablet ? 300.0 : 200.0;
    final padding = isTablet ? 32.0 : 16.0;
    final titleFontSize = isTablet ? 28.0 : 22.0;
    final descriptionFontSize = isTablet ? 18.0 : 16.0;
    final feeFontSize = isTablet ? 24.0 : 20.0;
    final buttonHeight = isTablet ? 60.0 : 50.0;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        automaticallyImplyLeading: false,
        title: const Text(
          "Flutter Course",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: padding, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                "assets/images/flutter_course.jpg",
                width: double.infinity,
                height: bannerHeight,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "Flutter and Dart Mobile Development Class",
              style: TextStyle(
                fontSize: titleFontSize,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: Text(
                '''Flutter & Dart Mobile Development Class အတန်းသစ်

🔸 Flutter ဆိုတာကတော့ Google ကထုတ်လုပ်ထားတဲ့ open-source UI software development kit တစ်ခုဖြစ်ပြီး Dart programming language ကို အသုံးပြုထားပါတယ်

🔸 Mobile Apps, Web development, Desktop development များလည်း ဖန်တီးရေးဆွဲနိုင်လို့ single codebase and multi-platform တစ်ခုလည်းဖြစ်ပါတယ်

🔸 အချိန်(၃)လအတွင်း mobile apps ကို ဖန်တီးနိုင်မှာဖြစ်ပါတယ်

✴️ စတင်ဖွင့်လှစ်မည့်နေ့ - 18.10.2025 (စနေနေ့)
✴️ သင်တန်းအချိန် - Sat - Sunday class (11:00 - 1:00 PM) ''',
                style: TextStyle(
                  fontSize: descriptionFontSize,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: padding, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: isTablet
            ? Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Course Fee: 400,000 Ks",
                    style: TextStyle(
                      fontSize: feeFontSize,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepOrange,
                    ),
                  ),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      minimumSize: Size(180, buttonHeight),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {},
                    icon: const Icon(Icons.shopping_cart, color: Colors.white),
                    label: const Text(
                      "Add to Cart",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              )
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Course Fee: 400,000 Ks",
                    style: TextStyle(
                      fontSize: feeFontSize,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepOrange,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      minimumSize: Size(double.infinity, buttonHeight),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {},
                    icon: const Icon(Icons.shopping_cart, color: Colors.white),
                    label: const Text(
                      "Add to Cart",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
