 import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:ui';
import '../commonclass/color.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> with SingleTickerProviderStateMixin {
  String selectedDateRange = "This Week";
  final List<String> dateRanges = ["Today", "This Week", "This Month", "Custom"];

  List<String> selectedStatus = ["Present"];
  final List<String> statuses = ["Present", "Absent", "Leave", "Holiday"];

  List<String> selectedSubjects = ["All"];
  final List<String> subjects = ["All", "Analytics", "Python", "Flutter", "UI/UX"];

  RangeValues _attendanceRange = const RangeValues(0, 100);

  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: _fadeController, curve: Curves.easeOut));
    _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero).animate(CurvedAnimation(parent: _fadeController, curve: Curves.easeOutQuart));
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF0F3FA),
      body: Stack(
        children: [
          // Premium Background Theme - Abstract Glowing Polygons
          Positioned(
            top: -100.h,
            right: -50.w,
            child: Transform.rotate(
              angle: -0.2,
              child: Container(
                width: 350.w,
                height: 350.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100.r),
                  gradient: LinearGradient(
                    colors: [AppColors.primary.withOpacity(0.3), Colors.transparent],
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 100.h,
            left: -80.w,
            child: Transform.rotate(
              angle: 0.4,
              child: Container(
                width: 300.w,
                height: 300.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100.r),
                  gradient: LinearGradient(
                    colors: [const Color(0xff03A9F4).withOpacity(0.2), Colors.transparent],
                    begin: Alignment.bottomLeft,
                    end: Alignment.topRight,
                  ),
                ),
              ),
            ),
          ),
          // Blur effect over the abstract shapes
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
              child: Container(color: Colors.white.withOpacity(0.2)),
            ),
          ),

          SafeArea(
            bottom: false,
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: Column(
                  children: [
                    // Custom Header
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 15.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.8),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                              boxShadow: [
                                BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))
                              ]
                            ),
                            child: IconButton(
                              icon: const Icon(Icons.close_rounded, color: Colors.black),
                              onPressed: () => Navigator.pop(context),
                            ),
                          ),
                          Text(
                            "Filters",
                            style: TextStyle(color: AppColors.textDark, fontSize: 20.sp, fontWeight: FontWeight.w900, letterSpacing: 0.5),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.8),
                              borderRadius: BorderRadius.circular(20.r),
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: TextButton(
                              onPressed: () {
                                HapticFeedback.lightImpact();
                                setState(() {
                                  selectedDateRange = "This Week";
                                  selectedStatus = ["Present"];
                                  selectedSubjects = ["All"];
                                  _attendanceRange = const RangeValues(0, 100);
                                });
                              },
                              child: Text(
                                "Reset", 
                                style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 13.sp)
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 15.h).copyWith(bottom: 130.h),
                        physics: const BouncingScrollPhysics(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Attendance Percentage Range (The Range Validator)
                            _buildSectionTitle("Attendance Range", Icons.data_usage_rounded),
                            SizedBox(height: 15.h),
                            _buildGlassContainer(
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text("${_attendanceRange.start.round()}%", style: TextStyle(fontWeight: FontWeight.w900, color: AppColors.primary, fontSize: 18.sp)),
                                      Text("${_attendanceRange.end.round()}%", style: TextStyle(fontWeight: FontWeight.w900, color: AppColors.primary, fontSize: 18.sp)),
                                    ],
                                  ),
                                  SizedBox(height: 15.h),
                                  SliderTheme(
                                    data: SliderThemeData(
                                      activeTrackColor: AppColors.primary,
                                      inactiveTrackColor: AppColors.primary.withOpacity(0.15),
                                      thumbColor: Colors.white,
                                      overlayColor: AppColors.primary.withOpacity(0.2),
                                      trackHeight: 8.h,
                                      trackShape: const RoundedRectSliderTrackShape(),
                                      rangeThumbShape: const RoundRangeSliderThumbShape(enabledThumbRadius: 12, elevation: 4),
                                    ),
                                    child: RangeSlider(
                                      values: _attendanceRange,
                                      min: 0,
                                      max: 100,
                                      divisions: 100,
                                      onChanged: (RangeValues values) {
                                        setState(() {
                                          _attendanceRange = values;
                                        });
                                      },
                                    ),
                                  ),
                                  SizedBox(height: 5.h),
                                  Text("Drag to filter students by attendance %", style: TextStyle(color: Colors.grey.shade500, fontSize: 10.sp, fontWeight: FontWeight.w600)),
                                ],
                              ),
                            ),
                            
                            SizedBox(height: 35.h),
                            _buildSectionTitle("Date Range", Icons.calendar_month_rounded),
                            SizedBox(height: 15.h),
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              physics: const BouncingScrollPhysics(),
                              clipBehavior: Clip.none,
                              child: _buildWrapOptions(dateRanges, [selectedDateRange], (val) {
                                setState(() => selectedDateRange = val);
                              }, multiSelect: false, scrollable: true),
                            ),
                            
                            SizedBox(height: 35.h),
                            _buildSectionTitle("Attendance Status", Icons.verified_rounded),
                            SizedBox(height: 15.h),
                            _buildWrapOptions(statuses, selectedStatus, (val) {
                              setState(() {
                                if (selectedStatus.contains(val) && selectedStatus.length > 1) {
                                  selectedStatus.remove(val);
                                } else if (!selectedStatus.contains(val)) {
                                  selectedStatus.add(val);
                                }
                              });
                            }, multiSelect: true),

                            SizedBox(height: 35.h),
                            _buildSectionTitle("Subjects", Icons.auto_awesome_mosaic_rounded),
                            SizedBox(height: 15.h),
                            _buildWrapOptions(subjects, selectedSubjects, (val) {
                              setState(() {
                                if (val == "All") {
                                  selectedSubjects = ["All"];
                                } else {
                                  selectedSubjects.remove("All");
                                  if (selectedSubjects.contains(val)) {
                                    selectedSubjects.remove(val);
                                  } else {
                                    selectedSubjects.add(val);
                                  }
                                  if (selectedSubjects.isEmpty) selectedSubjects = ["All"];
                                }
                              });
                            }, multiSelect: true),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          // Floating Bottom Apply Button
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.85),
                borderRadius: BorderRadius.vertical(top: Radius.circular(40.r)),
                boxShadow: [
                  BoxShadow(color: AppColors.primary.withOpacity(0.1), blurRadius: 30, offset: const Offset(0, -10))
                ]
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20.r),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                  child: ElevatedButton(
                    onPressed: () {
                      HapticFeedback.heavyImpact();
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      minimumSize: Size(double.infinity, 55.h),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
                      elevation: 10,
                      shadowColor: AppColors.primary.withOpacity(0.5),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.filter_list_rounded, color: Colors.white, size: 20.sp),
                        SizedBox(width: 8.w),
                        Text("Apply Filters", style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 1)),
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

  Widget _buildGlassContainer({required Widget child}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 25.h),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.7),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 20, offset: const Offset(0, 10))
        ],
      ),
      child: child,
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.8),
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(color: Colors.white, width: 2),
            boxShadow: [
              BoxShadow(color: AppColors.primary.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 4))
            ]
          ),
          child: Icon(icon, color: AppColors.primary, size: 18.sp),
        ),
        SizedBox(width: 12.w),
        Text(
          title,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w900,
            color: AppColors.textDark,
          ),
        ),
      ],
    );
  }

  Widget _buildWrapOptions(List<String> options, List<String> selectedList, Function(String) onTap, {bool multiSelect = false, bool scrollable = false}) {
    List<Widget> children = options.map((option) {
      bool isSelected = selectedList.contains(option);
      return GestureDetector(
        onTap: () {
          HapticFeedback.lightImpact();
          onTap(option);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: scrollable ? EdgeInsets.only(right: 12.w) : EdgeInsets.zero,
          padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.white.withOpacity(0.7),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: isSelected ? AppColors.primary : Colors.white, width: 1.5),
            boxShadow: isSelected ? [
              BoxShadow(color: AppColors.primary.withOpacity(0.4), blurRadius: 10, offset: const Offset(0, 4))
            ] : [
              BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6, offset: const Offset(0, 3))
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (multiSelect) ...[
                Icon(
                  isSelected ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded, 
                  color: isSelected ? Colors.white : Colors.grey.shade400, 
                  size: 16.sp
                ),
                SizedBox(width: 6.w),
              ],
              Text(
                option,
                style: TextStyle(
                  color: isSelected ? Colors.white : AppColors.textDark.withOpacity(0.8),
                  fontWeight: isSelected ? FontWeight.w900 : FontWeight.w700,
                  fontSize: 13.sp,
                ),
              ),
            ],
          ),
        ),
      );
    }).toList();

    if (scrollable) {
      return Row(children: children);
    }

    return Wrap(
      spacing: 12.w,
      runSpacing: 12.h,
      children: children,
    );
  }
}
