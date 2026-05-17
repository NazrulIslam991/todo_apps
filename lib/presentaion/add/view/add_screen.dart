import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/utils/utils.dart';

import '../../../../core/resources/constant/color_manager.dart';
import '../../../../core/resources/constant/style_manager.dart';
import '../../../../core/resources/constant/validator.dart';
import '../../widgets/custom_elevated_btn.dart';
import '../../widgets/custom_text_input_field.dart';
import '../viewmodel/add_view_model.dart';

class AddScreen extends ConsumerStatefulWidget {
  const AddScreen({super.key});

  @override
  ConsumerState<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends ConsumerState<AddScreen> {
  final _formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final dateController = TextEditingController();

  String _selectedCategory = 'Work';
  final List<String> _categories = ['Work', 'Personal', 'Shopping', 'Others'];

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    dateController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print(FirebaseAuth.instance.currentUser);
  }

  @override
  Widget build(BuildContext context) {
    final addState = ref.watch(addViewModelProvider);
    final isLoading = addState is AsyncLoading;

    return Scaffold(
      backgroundColor: ColorManager.white,
      appBar: AppBar(
        backgroundColor: ColorManager.white,
        automaticallyImplyLeading: false,
        elevation: 0,
        title: Text(
          "Create New Task",
          style: getSemiBoldStyle18_600(color: ColorManager.textDark),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- Task Title ---
                Text(
                  "Task Title",
                  style: getRegularStyle16_400(color: ColorManager.black300),
                ),
                SizedBox(height: 8.h),
                CustomTextField(
                  controller: titleController,
                  hintText: "What needs to be done?",
                  prefixIcon: Icons.title_outlined,
                  keyboardType: TextInputType.text,
                  validator: (value) =>
                      ValidationManager.validateRequired(value, "Title"),
                ),

                SizedBox(height: 20.h),

                // --- Description ---
                Text(
                  "Description",
                  style: getRegularStyle16_400(color: ColorManager.black300),
                ),
                SizedBox(height: 8.h),
                CustomTextField(
                  controller: descriptionController,
                  hintText: "Add details about this task...",
                  prefixIcon: Icons.description_outlined,
                  keyboardType: TextInputType.multiline,
                  validator: (value) =>
                      ValidationManager.validateRequired(value, "Description"),
                ),

                SizedBox(height: 20.h),

                // --- Category Dropdown ---
                Text(
                  "Category",
                  style: getRegularStyle16_400(color: ColorManager.black300),
                ),
                SizedBox(height: 8.h),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedCategory,
                      isExpanded: true,
                      icon: const Icon(Icons.arrow_drop_down),
                      items: _categories.map((String category) {
                        return DropdownMenuItem<String>(
                          value: category,
                          child: Text(category),
                        );
                      }).toList(),
                      onChanged: (newValue) {
                        setState(() {
                          _selectedCategory = newValue!;
                        });
                      },
                    ),
                  ),
                ),

                SizedBox(height: 20.h),

                // --- Due Date ---
                Text(
                  "Due Date",
                  style: getRegularStyle16_400(color: ColorManager.black300),
                ),
                SizedBox(height: 8.h),
                GestureDetector(
                  onTap: () => Utils.selectDate(context, dateController),
                  child: AbsorbPointer(
                    child: CustomTextField(
                      controller: dateController,
                      hintText: "Select dead-line date",
                      prefixIcon: Icons.calendar_today_outlined,
                      validator: (value) =>
                          ValidationManager.validateRequired(value, "Due date"),
                    ),
                  ),
                ),

                SizedBox(height: 40.h),

                // --- Add Button with Riverpod Execution ---
                isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : CustomElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            ref
                                .read(addViewModelProvider.notifier)
                                .addTask(
                                  title: titleController.text.trim(),
                                  description: descriptionController.text
                                      .trim(),
                                  category: _selectedCategory,
                                  dueDate: dateController.text.trim(),
                                  onSuccess: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          "Task Created Successfully!",
                                        ),
                                        backgroundColor: Colors.green,
                                      ),
                                    );
                                    titleController.clear();
                                    descriptionController.clear();
                                    dateController.clear();
                                  },
                                  onError: (error) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(error),
                                        backgroundColor: Colors.red,
                                      ),
                                    );
                                  },
                                );
                          }
                        },
                        text: 'Create Task',
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
