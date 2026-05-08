import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../commonclass/button.dart';
import '../commonclass/color.dart';
import '../commonclass/textfiled.dart';

class AddStudentScreen extends StatefulWidget {
  const AddStudentScreen({super.key});

  @override
  State<AddStudentScreen> createState() => _AddStudentScreenState();
}

class _AddStudentScreenState extends State<AddStudentScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Controllers to get data
  final nameController = TextEditingController();
  final rollController = TextEditingController();
  final classController = TextEditingController();
  final emailController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    rollController.dispose();
    classController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFF),
      appBar: AppBar(
        title: const Text("Add New Student", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: AppColors.primary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(25.w),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Student Details",
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.textDark),
              ),
              SizedBox(height: 20.h),
              CustomTextField(
                controller: nameController,
                hint: "Full Name", 
                icon: Icons.person_outline_rounded,
                validator: (v) => v!.isEmpty ? "Enter name" : null,
              ),
              CustomTextField(
                controller: rollController,
                hint: "Roll Number", 
                icon: Icons.numbers_rounded,
                validator: (v) => v!.isEmpty ? "Enter roll number" : null,
              ),
              CustomTextField(
                controller: classController,
                hint: "Class / Section", 
                icon: Icons.class_outlined,
                validator: (v) => v!.isEmpty ? "Enter class" : null,
              ),
              CustomTextField(
                controller: emailController,
                hint: "Email ID", 
                icon: Icons.email_outlined,
                validator: (v) => v!.isEmpty ? "Enter email" : null,
              ),
              SizedBox(height: 40.h),
              CustomButton(
                text: "Save Student",
                onTap: () {
                  if (_formKey.currentState!.validate()) {
                    // Create student data map
                    Map<String, String> newStudent = {
                      "name": nameController.text,
                      "roll": rollController.text,
                      "class": classController.text,
                      "email": emailController.text,
                    };

                    // Pass data back to the previous screen
                    Navigator.pop(context, newStudent);
                    
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Student Added Successfully!"), backgroundColor: Colors.green),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
