import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:ui';
import '../commonclass/color.dart';
import '../FilterScreen/FilterScreen.dart';

class AttendanceHistoryscreen extends StatefulWidget {
  const AttendanceHistoryscreen({super.key});

  @override
  State<AttendanceHistoryscreen> createState() => _AttendanceHistoryscreenState();
}

class _AttendanceHistoryscreenState extends State<AttendanceHistoryscreen> with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  late TabController _tabController;
  final List<String> modules = ["All", "Analytics", "Python", "Flutter", "UI/UX"];

  // Dummy History Data
  final List<Map<String, dynamic>> historyData = [
    {
      "course": "Analytics",
      "date": "Today, 24 Oct",
      "time": "10:30 AM",
      "present": 42,
      "total": 50,
      "color": 0xff6C63FF,
      "icon": Icons.analytics_rounded
    },
    {
      "course": "Python",
      "date": "Yesterday, 23 Oct",
      "time": "12:00 PM",
      "present": 38,
      "total": 45,
      "color": 0xffFFC107,
      "icon": Icons.terminal_rounded
    },
    {
      "course": "Flutter",
      "date": "22 Oct 2023",
      "time": "09:15 AM",
      "present": 45,
      "total": 45,
      "color": 0xff03A9F4,
      "isFlutter": true
    },
    {
      "course": "UI/UX",
      "date": "21 Oct 2023",
      "time": "02:30 PM",
      "present": 30,
      "total": 40,
      "color": 0xffE91E63,
      "icon": Icons.design_services_rounded
    },
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000));
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutQuart));
    
    _tabController = TabController(length: modules.length, vsync: this);
    
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF0F3FA),
      body: Stack(
        children: [
          SafeArea(
            bottom: false,
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔷 HEADER
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 15.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Tracking System",
                              style: TextStyle(
                                fontSize: 24.sp,
                                fontWeight: FontWeight.w900,
                                color: AppColors.textDark,
                                letterSpacing: 0.5,
                              ),
                            ),
                            Text(
                              "Analyze your attendance records",
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: Colors.grey.shade600,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        _buildCircleIconButton(Icons.filter_list_rounded, () {
                          HapticFeedback.lightImpact();
                          Navigator.push(context, MaterialPageRoute(builder: (_) => const FilterScreen()));
                        }),
                      ],
                    ),
                  ),

                  // 🔷 TOP LIGHT COLOR CONTAINERS (4 Stats)
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Row(
                      children: [
                        _buildStatCard("Total Sessions", "48", AppColors.primary, Icons.grid_view_rounded),
                        _buildStatCard("Present", "42", const Color(0xff00C853), Icons.person_search_rounded),
                        _buildStatCard("Absent", "06", const Color(0xffFF5252), Icons.person_off_rounded),
                        _buildStatCard("Performance", "87%", const Color(0xffFFAB00), Icons.analytics_rounded),
                      ],
                    ),
                  ),

                  SizedBox(height: 25.h),

                  // 🔷 TAB BAR ALIGNMENT (Centered/Properly Spaced)
                  Container(
                    height: 45.h,
                    margin: EdgeInsets.symmetric(horizontal: 20.w),
                    child: TabBar(
                      controller: _tabController,
                      isScrollable: true,
                      tabAlignment: TabAlignment.start,
                      dividerColor: Colors.transparent,
                      indicatorSize: TabBarIndicatorSize.tab,
                      labelColor: Colors.white,
                      unselectedLabelColor: Colors.grey.shade500,
                      labelPadding: EdgeInsets.symmetric(horizontal: 15.w),
                      indicator: BoxDecoration(
                        borderRadius: BorderRadius.circular(15.r),
                        color: AppColors.primary,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      tabs: modules.map((m) => Tab(child: Text(m, style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.bold)))).toList(),
                      onTap: (index) => setState(() {}),
                    ),
                  ),

                  SizedBox(height: 15.h),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 400),
                      child: _buildTrackingList(modules[_tabController.index]),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, Color color, IconData icon) {
    return Container(
      width: 120.w,
      margin: EdgeInsets.only(right: 12.w, bottom: 5.h),
      padding: EdgeInsets.all(15.w),
      decoration: BoxDecoration(
        // LIGHT COLOR BACKGROUND as requested
        color: color.withValues(alpha: 0.08), 
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: color.withValues(alpha: 0.1), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20.sp),
          SizedBox(height: 12.h),
          Text(
            value,
            style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.w900, color: AppColors.textDark),
          ),
          Text(
            label,
            style: TextStyle(fontSize: 10.sp, color: Colors.grey.shade600, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildTrackingList(String category) {
    List<Map<String, dynamic>> filteredData = category == "All" 
        ? historyData 
        : historyData.where((item) => item["course"] == category).toList();

    if (filteredData.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.history_toggle_off_rounded, size: 60.sp, color: Colors.grey.shade300),
            SizedBox(height: 15.h),
            Text("No tracking data available", style: TextStyle(color: Colors.grey, fontSize: 14.sp)),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      physics: const BouncingScrollPhysics(),
      itemCount: filteredData.length,
      itemBuilder: (context, index) {
        final item = filteredData[index];
        return _buildHistoryTrackingItem(item);
      },
    );
  }

  Widget _buildHistoryTrackingItem(Map<String, dynamic> item) {
    final Color itemColor = Color(item["color"]);
    final double percentage = item["present"] / item["total"];

    return Container(
      margin: EdgeInsets.only(bottom: 15.h),
      padding: EdgeInsets.all(15.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 15,
            offset: const Offset(0, 8),
          )
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: itemColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(15.r),
                ),
                child: item["isFlutter"] == true 
                    ? const FlutterLogo(size: 24) 
                    : Icon(item["icon"], color: itemColor, size: 24.sp),
              ),
              SizedBox(width: 15.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item["course"], style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                    SizedBox(height: 2.h),
                    Text("${item["date"]} • ${item["time"]}", style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade500)),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(color: Colors.grey.shade100),
                ),
                child: Text(
                  "${(percentage * 100).toInt()}%",
                  style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w900, color: itemColor),
                ),
              ),
            ],
          ),
          SizedBox(height: 15.h),
          Row(
            children: [
              Expanded(
                child: LinearProgressIndicator(
                  value: percentage,
                  minHeight: 6.h,
                  borderRadius: BorderRadius.circular(10.r),
                  backgroundColor: Colors.grey.shade100,
                  valueColor: AlwaysStoppedAnimation<Color>(itemColor),
                ),
              ),
              SizedBox(width: 15.w),
              Text(
                "${item["present"]}/${item["total"]}",
                style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold, color: Colors.grey.shade700),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCircleIconButton(IconData icon, VoidCallback onTap) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))
        ]
      ),
      child: IconButton(
        icon: Icon(icon, color: AppColors.primary, size: 20.sp),
        onPressed: onTap,
      ),
    );
  }
}
