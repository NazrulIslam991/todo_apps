import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/utils/utils.dart';

import '../../../core/resources/constant/color_manager.dart';
import '../../../core/resources/constant/style_manager.dart';
import '../../../data/repositories/todo_repo.dart';
import '../viewmodel/todo_list_viewmodel.dart';

class TodoListScreen extends ConsumerWidget {
  const TodoListScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todoFetch = ref.watch(todoListStreamProvider);
    final repo = ref.read(todoRepositoryProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "My Tasks",
          style: getSemiBoldStyle18_600(color: ColorManager.textDark),
        ),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: todoFetch.when(
        data: (QuerySnapshot snapshot) {
          final docs = snapshot.docs;

          if (docs.isEmpty) {
            return ListView(
              children: [
                SizedBox(height: 200.h),
                Center(child: Text("No tasks found! Try adding some.")),
              ],
            );
          }

          return ListView.builder(
            physics: AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final docId = docs[index].id;
              final task = docs[index].data() as Map<String, dynamic>;

              final String title = task['title'] ?? 'No Title';
              final String description =
                  task['description'] ?? 'No Description';
              final String category = task['category'] ?? 'General';
              final String dueDate = task['dueDate'] ?? '';
              final bool isCompleted = task['isCompleted'] ?? false;

              return Dismissible(
                key: Key(docId),
                direction: DismissDirection.horizontal,

                background: Container(
                  margin: EdgeInsets.only(bottom: 12.h),
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  decoration: BoxDecoration(
                    color: Colors.green.shade600,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  alignment: Alignment.centerLeft,
                  child: Row(
                    children: [
                      Icon(Icons.check_circle_outline, color: Colors.white),
                      SizedBox(width: 8),
                      Text(
                        "Toggle Status",
                        style: getRegularStyle14_400(color: ColorManager.white),
                      ),
                    ],
                  ),
                ),

                secondaryBackground: Container(
                  margin: EdgeInsets.only(bottom: 12.h),
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  decoration: BoxDecoration(
                    color: Colors.red.shade600,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  alignment: Alignment.centerRight,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "Delete Task",
                        style: getRegularStyle14_400(color: ColorManager.white),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.delete_outline, color: Colors.white),
                    ],
                  ),
                ),

                confirmDismiss: (direction) async {
                  if (direction == DismissDirection.startToEnd) {
                    await repo.toggleTodoStatus(docId, isCompleted);

                    if (context.mounted) {
                      Utils.showToast(
                        message: "Task status updated!",
                        backgroundColor: ColorManager.green500,
                        textColor: ColorManager.white,
                      );
                    }
                    return false;
                  } else if (direction == DismissDirection.endToStart) {
                    await repo.deleteTodo(docId);

                    if (context.mounted) {
                      Utils.showToast(
                        message: "Task deleted successfully!",
                        backgroundColor: ColorManager.green500,
                        textColor: ColorManager.white,
                      );
                    }
                    return true;
                  }
                  return false;
                },

                child: Card(
                  margin: EdgeInsets.only(bottom: 12.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  elevation: 1,
                  child: ListTile(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 8.h,
                    ),
                    leading: CircleAvatar(
                      backgroundColor: isCompleted
                          ? Colors.green.shade50
                          : Colors.blue.shade50,
                      child: Icon(
                        category == 'Work'
                            ? Icons.work_outline
                            : Icons.assignment_outlined,
                        color: isCompleted ? Colors.green : Colors.blue,
                      ),
                    ),
                    title: Text(
                      title,
                      style: getSemiBoldStyle18_600(
                        color: ColorManager.blackColor,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 4.h),
                        Text(
                          description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 6.h),
                        Row(
                          children: [
                            Icon(
                              Icons.calendar_today,
                              size: 12.sp,
                              color: Colors.grey,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              dueDate,
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
        loading: () => Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => ListView(
          children: [
            SizedBox(height: 200.h),
            Center(child: Text("Error: ${error.toString()}")),
          ],
        ),
      ),
    );
  }
}
