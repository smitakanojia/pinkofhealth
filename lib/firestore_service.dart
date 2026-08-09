// firestore_service.dart
// Stub for Firestore integration
// Replace with actual Firebase Firestore implementation

import '../../models/routine.dart';
import '../../models/user.dart';

class FirestoreService {
  // Users
  static Future<User?> getUser(String userId) async {
    // TODO: Fetch from Firestore
    await Future.delayed(const Duration(milliseconds: 300));
    if (userId == 'u1') return User.dummyAsha;
    if (userId == 'u2') return User.dummyDad;
    return null;
  }

  static Future<void> updateUser(User user) async {
    // TODO: Update in Firestore
    await Future.delayed(const Duration(milliseconds: 300));
  }

  // Routine Tasks
  static Future<List<RoutineTask>> getTasksForUser(String userId) async {
    // TODO: Fetch from Firestore
    await Future.delayed(const Duration(milliseconds: 300));
    if (userId == 'u2') return RoutineTask.dummyDadTasks;
    return RoutineTask.dummyAshaTasks;
  }

  static Future<void> addTask(RoutineTask task, String userId) async {
    // TODO: Add to Firestore
    await Future.delayed(const Duration(milliseconds: 300));
  }

  static Future<void> markTaskDone(String taskId, String userId) async {
    // TODO: Update in Firestore
    await Future.delayed(const Duration(milliseconds: 300));
  }

  // Family Circle
  static Future<List<FamilyMember>> getFamilyCircle(String userId) async {
    // TODO: Fetch from Firestore
    await Future.delayed(const Duration(milliseconds: 300));
    return FamilyMember.dummyCircle;
  }
}
