import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../commonclass/color.dart';
import 'dart:ui';
import '../HomeScreen/ScanScreen.dart';

class CourseDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> sessionData;

  const CourseDetailsScreen({super.key, required this.sessionData});

  @override
  State<CourseDetailsScreen> createState() => _CourseDetailsScreenState();
}

class _CourseDetailsScreenState extends State<CourseDetailsScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final session = widget.sessionData;
    final Color courseColor = Color(session["color"]);

    return Scaffold(
      backgroundColor: const Color(0xffF8FAFF),
      body: Stack(
        children: [


          CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              _buildSliverAppBar(session, courseColor),
              SliverToBoxAdapter(
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Padding(
                    padding: EdgeInsets.all(20.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildInfoCards(courseColor, session),
                        SizedBox(height: 25.h),
                        Text(
                          "Attendance Stats",
                          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.textDark),
                        ),
                        SizedBox(height: 15.h),
                        _buildStatsCard(courseColor),
                        SizedBox(height: 25.h),
                        Text(
                          "Recent Students",
                          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.textDark),
                        ),
                        SizedBox(height: 15.h),
                        _buildStudentsList(),
                        SizedBox(height: 100.h), // Bottom padding
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Bottom Fixed Button
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, -5))
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20.r),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: ElevatedButton(
                    onPressed: () {
                      HapticFeedback.lightImpact();
                      Navigator.push(context, MaterialPageRoute(builder: (context) => ScanScreen(courseName: session["subject"])));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: courseColor,
                      padding: EdgeInsets.symmetric(vertical: 18.h),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
                      elevation: 0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.qr_code_scanner_rounded, color: Colors.white),
                        SizedBox(width: 10.w),
                        Text(
                          "Mark Attendance Now",
                          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(Map<String, dynamic> session, Color courseColor) {
    return SliverAppBar(
      expandedHeight: 260.h,
      floating: false,
      pinned: true,
      backgroundColor: courseColor,
      elevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle.light,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [courseColor, courseColor.withBlue((courseColor.blue + 30).clamp(0, 255))],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.only(top: 85.h, left: 20.w, right: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _getCourseLogo(session, 70.sp),
                  SizedBox(height: 12.h),
                  Text(
                    session["subject"],
                    style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold, color: Colors.white),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 8.h),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Text(
                      session["class"],
                      style: TextStyle(fontSize: 13.sp, color: Colors.white, fontWeight: FontWeight.w600),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _getCourseLogo(Map<String, dynamic> session, [double? size]) {
    double iconSize = size ?? 40.sp;
    String subject = session["subject"]?.toString().toLowerCase() ?? "";
    if (subject.contains("flutter")) {
      return FlutterLogo(size: iconSize);
    } else if (subject.contains("python")) {
      return Image.network(
        "https://img.icons8.com/color/144/000000/python--v1.png",
        height: iconSize,
        width: iconSize,
        errorBuilder: (context, error, stackTrace) => Icon(Icons.code_rounded, color: Colors.white, size: iconSize),
      );
    } else if (subject.contains("data analytics") || subject.contains("analytics")) {
      return Image.network(
        "https://img.icons8.com/color/144/000000/combo-chart--v1.png",
        height: iconSize,
        width: iconSize,
        errorBuilder: (context, error, stackTrace) => Icon(Icons.analytics_rounded, color: Colors.white, size: iconSize),
      );
    } else if (subject.contains("ui/ux") || subject.contains("design")) {
      return Image.network(
        "https://img.icons8.com/color/144/000000/design.png",
        height: iconSize,
        width: iconSize,
        errorBuilder: (context, error, stackTrace) => Icon(Icons.design_services_rounded, color: Colors.white, size: iconSize),
      );
    }
    
    // Fallback
    if (session["isFlutter"] == true) {
      return FlutterLogo(size: iconSize);
    }
    return Icon(session["icon"] ?? Icons.book_rounded, color: Colors.white, size: iconSize);
  }

  Widget _buildInfoCards(Color courseColor, Map<String, dynamic> session) {
    return Row(
      children: [
        Expanded(
          child: _buildSmallInfoCard(Icons.access_time_filled_rounded, "Time", session["time"], courseColor),
        ),
        SizedBox(width: 15.w),
        Expanded(
          child: _buildSmallInfoCard(Icons.meeting_room_rounded, "Room", session["class"].split('-').last.trim(), courseColor),
        ),
      ],
    );
  }

  Widget _buildSmallInfoCard(IconData icon, String title, String value, Color color) {
    return Container(
      padding: EdgeInsets.all(15.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, 8))
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 20.sp),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade500)),
                SizedBox(height: 4.h),
                Text(value, style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: AppColors.textDark), maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCard(Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 18.h),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, color.withOpacity(0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(25.r),
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10))
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem("Total", "45", Colors.white),
          Container(width: 1, height: 40.h, color: Colors.white.withOpacity(0.3)),
          _buildStatItem("Present", "36", Colors.white),
          Container(width: 1, height: 40.h, color: Colors.white.withOpacity(0.3)),
          _buildStatItem("Absent", "7", Colors.white),
          Container(width: 1, height: 40.h, color: Colors.white.withOpacity(0.3)),
          _buildStatItem("Leave", "2", Colors.white),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, Color textColor) {
    return Expanded(
      child: Column(
        children: [
          FittedBox(child: Text(value, style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.w900, color: textColor))),
          SizedBox(height: 5.h),
          FittedBox(child: Text(label, style: TextStyle(fontSize: 11.sp, color: textColor.withOpacity(0.8), fontWeight: FontWeight.w500))),
        ],
      ),
    );
  }

  Widget _buildStudentsList() {
    // Dummy student data
    List<Map<String, dynamic>> students = [
      {"name": "Aarav Sharma", "id": "STU001", "status": "Present", "image": "assets/images/splash3.jpg"},
      {"name": "Priya Patel", "id": "STU002", "status": "Present", "image": "assets/images/splash3.jpg"},
      {"name": "Rohan Verma", "id": "STU003", "status": "Absent", "image": "assets/images/splash3.jpg"},
      {"name": "Ananya Singh", "id": "STU004", "status": "Leave", "image": "assets/images/splash3.jpg"},
      {"name": "Kabir Desai", "id": "STU005", "status": "Present", "image": "assets/images/splash3.jpg"},
    ];

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: students.length,
      itemBuilder: (context, index) {
        final student = students[index];
        return Container(
          margin: EdgeInsets.only(bottom: 12.h),
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18.r),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 5))],
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 25.r,
                backgroundImage: const AssetImage("assets/images/splash3.jpg"),
              ),
              SizedBox(width: 15.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(student["name"], style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp, color: AppColors.textDark)),
                    SizedBox(height: 4.h),
                    Text(student["id"], style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade500)),
                  ],
                ),
              ),
              Builder(
                builder: (context) {
                  Color statusColor;
                  if (student["status"] == "Present") {
                    statusColor = Colors.green;
                  } else if (student["status"] == "Absent") {
                    statusColor = Colors.red;
                  } else {
                    statusColor = Colors.orange;
                  }

                  return Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Text(
                      student["status"],
                      style: TextStyle(color: statusColor, fontSize: 12.sp, fontWeight: FontWeight.bold),
                    ),
                  );
                }
              )
            ],
          ),
        );
      },
    );
  }
}
