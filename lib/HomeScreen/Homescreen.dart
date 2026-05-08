import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../commonclass/color.dart';
import '../commonclass/textfiled.dart';
import 'ScanScreen.dart';
import 'AddStudentScreen.dart';
import 'ReportScreen.dart';
import '../coursedetailesscreen/CourseDetailsScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../LoginScreen/Loginscreen.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  final List<Map<String, dynamic>> sessions = [
    {
      "subject": "Data Analytics",
      "class": "Batch A - Room 101",
      "time": "10:30 AM",
      "status": "Next Session",
      "color": 0xff6C63FF,
      "icon": Icons.analytics_rounded,
      "isFlutter": false
    },
    {
      "subject": "Flutter Development",
      "class": "Batch E - Room 105",
      "time": "11:15 AM",
      "status": "Upcoming",
      "color": 0xff03A9F4,
      "isFlutter": true
    },
    {
      "subject": "Python Programming",
      "class": "Batch B - Room 204",
      "time": "12:00 PM",
      "status": "Upcoming",
      "color": 0xffFFC107,
      "icon": Icons.terminal_rounded,
      "isFlutter": false
    },
    {
      "subject": "UI/UX Design",
      "class": "Batch C - Lab 2",
      "time": "02:30 PM",
      "status": "Upcoming",
      "color": 0xffE91E63,
      "icon": Icons.design_services_rounded,
      "isFlutter": false
    },
  ];

  void _showMoreOptions() {
    HapticFeedback.lightImpact();
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(30.r))),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(25.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(10))),
              SizedBox(height: 25.h),
              _moreOptionTile(Icons.person_outline_rounded, "View Profile"),
              _moreOptionTile(Icons.history_rounded, "Attendance History"),
              _moreOptionTile(Icons.settings_outlined, "App Settings"),
              _moreOptionTile(Icons.logout_rounded, "Logout", color: Colors.red, onTap: () async {
                Navigator.pop(context);
                final prefs = await SharedPreferences.getInstance();
                await prefs.setBool('isLoggedIn', false);
                if (!mounted) return;
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                  (route) => false,
                );
              }),
              SizedBox(height: 20.h),
            ],
          ),
        );
      },
    );
  }

  Widget _moreOptionTile(IconData icon, String title, {Color? color, VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon, color: color ?? AppColors.primary),
      title: Text(title,
          style: TextStyle(
              fontWeight: FontWeight.w600, color: color ?? AppColors.textDark)),
      onTap: onTap ?? () => Navigator.pop(context),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFF),
      body: Column(
        children: [
          /// 🔷 PREMIUM HEADER (Responsive)
          Container(
            width: 1.sw,
            padding: EdgeInsets.only(top: 60.h, left: 20.w, right: 20.w, bottom: 25.h),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primary, AppColors.primary.withAlpha((0.8 * 255).toInt())],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40.r),
                bottomRight: Radius.circular(40.r),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withAlpha((0.3 * 255).toInt()),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                )
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Hello, 👋",
                            style: TextStyle(
                              color: Colors.white.withAlpha((0.9 * 255).toInt()),
                              fontSize: 16.sp,
                            ),
                          ),
                          Text(
                            "Prof. John Doe",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24.sp,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Container(
                      padding: EdgeInsets.all(3.r),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white.withAlpha((0.4 * 255).toInt()), width: 2),
                      ),
                      child: CircleAvatar(
                        radius: 25.r,
                        backgroundImage: const AssetImage("assets/images/splash3.jpg"),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    IconButton(
                      onPressed: () async {
                        final prefs = await SharedPreferences.getInstance();
                        await prefs.setBool('isLoggedIn', false);
                        if (!context.mounted) return;
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => const LoginScreen()),
                          (route) => false,
                        );
                      },
                      icon: Icon(Icons.logout_rounded, color: Colors.white, size: 28.sp),
                    )
                  ],
                ),
                SizedBox(height: 25.h),
                const CustomTextField(
                  hint: "Search classes...",
                  icon: Icons.search_rounded,
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// 📊 ATTENDANCE OVERVIEW (Fixed Overflow)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildSummaryCard("85%", "Avg. Present", Icons.trending_up_rounded),
                      SizedBox(width: 12.w),
                      _buildSummaryCard("12", "Classes Today", Icons.calendar_today_rounded),
                    ],
                  ),

                  SizedBox(height: 30.h),

                  /// ⚡ QUICK ACTIONS (Fixed Row Overflow)
                  Text(
                    "Quick Actions",
                    style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w800, color: AppColors.textDark),
                  ),
                  SizedBox(height: 15.h),
                  Row(
                    children: [
                      _buildIconButton(Icons.qr_code_scanner_rounded, "Scan", Colors.deepPurpleAccent, () {
                        HapticFeedback.lightImpact();
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const ScanScreen(courseName: "General Attendance")));
                      }),
                      _buildIconButton(Icons.person_add_alt_1_rounded, "Add", Colors.blue, () {
                        HapticFeedback.lightImpact();
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const AddStudentScreen()));
                      }),
                      _buildIconButton(Icons.analytics_rounded, "Report", Colors.pinkAccent, () {
                        HapticFeedback.lightImpact();
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const ReportScreen()));
                      }),
                      _buildIconButton(Icons.more_horiz_rounded, "More", Colors.blueGrey, _showMoreOptions),
                    ],
                  ),

                  SizedBox(height: 30.h),

                  /// 📅 TODAY'S SCHEDULE
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          "Today's Schedule",
                          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w800, color: AppColors.textDark),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text("View Full", style: TextStyle(fontSize: 14.sp, color: AppColors.primary, fontWeight: FontWeight.w600)),
                    ],
                  ),
                  SizedBox(height: 15.h),

                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: sessions.length,
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      return _buildSessionItem(sessions[index]);
                    },
                  ),
                  SizedBox(height: 80.h), // Bottom padding for floating bar
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSessionItem(Map<String, dynamic> session) {
    bool isNext = session["status"] == "Next Session";
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        Navigator.push(context, MaterialPageRoute(builder: (context) => CourseDetailsScreen(sessionData: session)));
      },
      child: Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(15.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22.r),
        boxShadow: [
          // Subtle shadow for course item
          BoxShadow(
              color: AppColors.primary.withAlpha((0.08 * 255).toInt()), 
              blurRadius: 15, 
              offset: const Offset(0, 8))
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: Color(session["color"]).withAlpha((0.1 * 255).toInt()),
              borderRadius: BorderRadius.circular(15.r),
            ),
            child: session["isFlutter"] == true 
                ? const FlutterLogo(size: 26)
                : Icon(session["icon"], color: Color(session["color"]), size: 26.sp),
          ),
          SizedBox(width: 15.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        session["subject"],
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp, color: AppColors.textDark),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (isNext) ...[
                      SizedBox(width: 8.w),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                        decoration: BoxDecoration(
                          color: Colors.orange.withAlpha((0.1 * 255).toInt()),
                          borderRadius: BorderRadius.circular(5.r),
                        ),
                        child: Text("Live", style: TextStyle(color: Colors.orange, fontSize: 10.sp, fontWeight: FontWeight.bold)),
                      ),
                    ]
                  ],
                ),
                SizedBox(height: 4.h),
                Text(
                  session["class"],
                  style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade500),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4.h),
                Row(
                  children: [
                    Icon(Icons.access_time_rounded, size: 14.sp, color: Colors.grey),
                    SizedBox(width: 5.w),
                    Text(session["time"], style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade600, fontWeight: FontWeight.w500)),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(width: 10.w),
          ElevatedButton(
            onPressed: () {
              HapticFeedback.lightImpact();
              Navigator.push(context, MaterialPageRoute(builder: (context) => ScanScreen(courseName: session["subject"])));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(session["color"]),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              elevation: 0,
            ),
            child: Text("Mark", style: TextStyle(color: Colors.white, fontSize: 12.sp, fontWeight: FontWeight.bold)),
          )
        ],
      ),
      ),
    );
  }

  Widget _buildSummaryCard(String val, String label, IconData icon) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(15.w),
        decoration: BoxDecoration(
          // Light Purple Background
          color: AppColors.primary.withAlpha((0.05 * 255).toInt()),
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: AppColors.primary.withAlpha((0.1 * 255).toInt())),
          boxShadow: [
            // Soft Purple Shadow
            BoxShadow(
                color: AppColors.primary.withAlpha((0.12 * 255).toInt()), 
                blurRadius: 20, 
                offset: const Offset(0, 10))
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
              child: Icon(icon, color: AppColors.primary, size: 20.sp),
            ),
            SizedBox(height: 12.h),
            Text(val, style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.w900, color: AppColors.primary)),
            FittedBox(
              child: Text(label, style: TextStyle(fontSize: 12.sp, color: AppColors.textDark.withAlpha((0.7 * 255).toInt()), fontWeight: FontWeight.w500)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIconButton(IconData icon, String label, Color color, VoidCallback onTap) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18.r),
        child: Column(
          children: [
            Container(
              height: 55.h,
              width: 55.w,
              decoration: BoxDecoration(
                color: color.withAlpha((0.1 * 255).toInt()),
                borderRadius: BorderRadius.circular(18.r),
              ),
              child: Icon(icon, color: color, size: 28.sp),
            ),
            SizedBox(height: 8.h),
            FittedBox(
              child: Text(label, style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.w600, color: AppColors.textDark)),
            ),
          ],
        ),
      ),
    );
  }
}
