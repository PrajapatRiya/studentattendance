import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../commonclass/button.dart';
import '../commonclass/color.dart';
import '../commonclass/textfiled.dart';

class EditStudentScreen extends StatefulWidget {
  final Map<String, String> student;
  const EditStudentScreen({super.key, required this.student});

  @override
  State<EditStudentScreen> createState() => _EditStudentScreenState();
}

class _EditStudentScreenState extends State<EditStudentScreen> {
  final _formKey = GlobalKey<FormState>();
  
  late TextEditingController nameController;
  late TextEditingController rollController;
  late TextEditingController classController;
  late TextEditingController emailController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.student["name"]);
    rollController = TextEditingController(text: widget.student["roll"]);
    classController = TextEditingController(text: widget.student["class"]);
    emailController = TextEditingController(text: widget.student["email"]);
  }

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
        title: const Text("Edit Student", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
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
                "Update Student Details",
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
                text: "Update Details",
                onTap: () {
                  if (_formKey.currentState!.validate()) {
                    Map<String, String> updatedStudent = {
                      "name": nameController.text,
                      "roll": rollController.text,
                      "class": classController.text,
                      "email": emailController.text,
                    };
                    Navigator.pop(context, updatedStudent);
                    
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Student Updated Successfully!"), backgroundColor: Colors.blue),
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
