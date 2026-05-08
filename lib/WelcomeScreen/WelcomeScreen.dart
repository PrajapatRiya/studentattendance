import 'package:flutter/material.dart';
import '../LoginScreen/Loginscreen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final PageController _controller = PageController();
  int currentIndex = 0;

  final List<Map<String, String>> data = [
    {
      "image": "assets/images/W1.avif",
      "title": "Structured Schedule",
      "desc": "Manage your daily attendance easily"
    },
    {
      "image": "assets/images/W2.jpg",
      "title": "Scan Attendance",
      "desc": "Fast and smart attendance tracking"
    },
    {
      "image": "assets/images/W3.jpg",
      "title": "Perfect Solution",
      "desc": "Everything in one place"
    },
  ];

  void _next() {
    if (currentIndex == data.length - 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    } else {
      _controller.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xffEEF1FF),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: w * 0.05),
              child: Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: _next,
                  child: const Text(
                    "Skip",
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: data.length,
                onPageChanged: (i) => setState(() => currentIndex = i),
                itemBuilder: (_, i) {
                  final item = data[i];

                  return Center(
                    child: Container(
                      height: h * 0.65,
                      width: w * 0.85,
                      padding: EdgeInsets.symmetric(
                        vertical: h * 0.03,
                        horizontal: w * 0.06,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xffffffff),
                            Color(0xffF4F6FF),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(90),
                          topRight: Radius.circular(90),
                          bottomLeft: Radius.circular(30),
                          bottomRight: Radius.circular(30),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xff5F52EE).withOpacity(0.15),
                            blurRadius: 35,
                            offset: const Offset(0, 15),
                          ),
                        ],
                      ),

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height: h * 0.18,
                            width: w * 0.42,
                            alignment: Alignment.center,
                            child: Image.asset(
                              item["image"]!,
                              fit: BoxFit.contain,
                            ),
                          ),
                          Column(
                            children: [
                              Text(
                                item["title"]!,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: h * 0.028,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xff2D2D2D),
                                ),
                              ),
                              SizedBox(height: h * 0.015),
                              Text(
                                item["desc"]!,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: h * 0.017,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                          InkWell(
                            borderRadius: BorderRadius.circular(40),
                            onTap: _next,
                            child: Container(
                              height: h * 0.06,
                              width: double.infinity,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xff5F52EE),
                                    Color(0xff8F7BFF),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(40),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xff5F52EE)
                                        .withOpacity(0.4),
                                    blurRadius: 15,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: Text(
                                currentIndex == data.length - 1
                                    ? "Get Started"
                                    : "Next",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: h * 0.02,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                data.length,
                    (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 6,
                  width: currentIndex == i ? 22 : 8,
                  decoration: BoxDecoration(
                    color: currentIndex == i
                        ? const Color(0xff5F52EE)
                        : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),

            SizedBox(height: h * 0.05),
          ],
        ),
      ),
    );
  }
}