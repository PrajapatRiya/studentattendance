import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../commonclass/color.dart';

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFF),
      appBar: AppBar(
        title: const Text("Attendance Reports",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: AppColors.primary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Weekly Statistics",
              style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark),
            ),
            SizedBox(height: 20.h),

            /// 📈 ATTRACTIVE CUSTOM GRAPH
            Container(
              height: 240.h,
              width: double.infinity,
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25.r),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  )
                ],
              ),
              child: Column(
                children: [
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        _buildBar(0.4, "Mon"),
                        _buildBar(0.7, "Tue"),
                        _buildBar(0.9, "Wed"),
                        _buildBar(0.6, "Thu"),
                        _buildBar(0.8, "Fri"),
                        _buildBar(0.5, "Sat"),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 35.h),

            Text(
              "Recent Reports",
              style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark),
            ),
            SizedBox(height: 15.h),

            /// Updated Subjects: Data Analytics, Flutter, Python
            _buildReportTile("Data Analytics", "92% Present",
                icon: Icons.analytics_rounded, color: Colors.orange),
            _buildReportTile("Flutter Development", "85% Present",
                color: Colors.blue, isFlutter: true),
            _buildReportTile("Python Programming", "78% Present",
                icon: Icons.terminal_rounded, color: Colors.green),
            _buildReportTile("UI/UX Design", "95% Present",
                icon: Icons.design_services_rounded, color: Colors.pink),
          ],
        ),
      ),
    );
  }

  Widget _buildBar(double heightFactor, String day) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          height: 140.h * heightFactor,
          width: 14.w,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.primary,
                AppColors.primary.withValues(alpha: 0.4)
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(10.r),
          ),
        ),
        SizedBox(height: 8.h),
        Text(day,
            style: TextStyle(
                fontSize: 10.sp, color: Colors.grey, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildReportTile(String title, String stat,
      {IconData? icon, required Color color, bool isFlutter = false}) {
    return Container(
      margin: EdgeInsets.only(bottom: 15.h),
      padding: EdgeInsets.all(15.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(15.r),
            ),
            child: isFlutter
                ? const FlutterLogo(size: 24)
                : Icon(icon, color: color, size: 24.sp),
          ),
          SizedBox(width: 15.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.sp,
                        color: AppColors.textDark)),
                Text("Overall attendance: $stat",
                    style: TextStyle(color: Colors.grey, fontSize: 11.sp)),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios_rounded, size: 14.sp, color: Colors.grey[300]),
        ],
      ),
    );
  }
}
