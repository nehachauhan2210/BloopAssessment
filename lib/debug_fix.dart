import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// Mocking models and services for compilation
class LessonModel {
  final String id;
  final String title;
  LessonModel({required this.id, required this.title});
  factory LessonModel.fromJson(Map<String, dynamic> json) => LessonModel(id: json['id'], title: json['title']);
  Map<String, dynamic> toJson() => {'id': id, 'title': title};
}

class LessonFirestoreService {
  Future<List<LessonModel>> fetchLessons() async => [];
}

class ImageCacheService {
  Future<String?> resolveThumbnail(String id) async => null;
}

class LessonTile extends StatelessWidget {
  final LessonModel lesson;
  final String? thumbnail;
  const LessonTile({super.key, required this.lesson, this.thumbnail});
  @override
  Widget build(BuildContext context) => ListTile(title: Text(lesson.title));
}

// Fixed Provider for Bug 3
final lessonThumbnailProvider = FutureProvider.family<String?, String>((ref, id) {
  return ImageCacheService().resolveThumbnail(id);
});

final lessonNotifierProvider = AsyncNotifierProvider<LessonNotifier, List<LessonModel>>(LessonNotifier.new);

class LessonCacheService {
  late Box _box;
  
  Future<void> init() async {
    // BUG 1 FIX: Use getApplicationSupportDirectory() instead of getApplicationDocumentsDirectory().
    // Consequence: Using the Documents directory makes internal cache files visible to the user 
    // in file managers and includes them in cloud backups (iCloud/Google Drive), which is 
    // wasteful and technically incorrect for temporary/reconstructible data.
    final dir = await getApplicationSupportDirectory();
    Hive.init(dir.path); 
    _box = await Hive.openBox('lessons');
  }

  Future<void> saveLesson(LessonModel lesson) async {
    await _box.put(lesson.id, lesson.toJson());
  }

  Future<LessonModel?> getLesson(String id) async {
    final data = _box.get(id);
    // BUG 2 FIX: Added null check before passing to fromJson.
    // Consequence: If the key doesn't exist in Hive, it returns null. Passing null to 
    // LessonModel.fromJson would cause a runtime exception (TypeError).
    if (data == null) return null;
    return LessonModel.fromJson(Map<String, dynamic>.from(data));
  }

  Future<void> clearAll() async {
    await _box.clear();
  }
}

class LessonNotifier extends AsyncNotifier<List<LessonModel>> {
  @override
  Future<List<LessonModel>> build() async {
    final cache = LessonCacheService();
    await cache.init();
    return _fetchAndCache(cache);
  }

  Future<List<LessonModel>> _fetchAndCache(LessonCacheService cache) async {
    final lessons = await LessonFirestoreService().fetchLessons();
    if (lessons.isNotEmpty) {
      await cache.saveLesson(lessons.first);
    }
    return lessons;
  }
}

class LessonListWidget extends StatelessWidget {
  const LessonListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, _) {
        final lessonsAsync = ref.watch(lessonNotifierProvider);
        return lessonsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Error: $e')),
          data: (lessons) {
            return ListView.builder(
              itemCount: lessons.length,
              itemBuilder: (context, index) {
                final lesson = lessons[index];
                // BUG 3 FIX: Replaced FutureBuilder with a Riverpod provider (lessonThumbnailProvider).
                // Consequence: FutureBuilder inside ListView.builder creates a new Future every time 
                // the row is rebuilt or scrolled into view. This causes severe performance lag, 
                // flickering UI, and redundant service calls.
                return Consumer(
                  builder: (context, ref, _) {
                    final thumbnail = ref.watch(lessonThumbnailProvider(lesson.id)).valueOrNull;
                    return LessonTile(
                      lesson: lesson,
                      thumbnail: thumbnail,
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }
}

// BUG 4 FIX: Cancel previous subscription before starting a new one.
// Consequence: Each call to listenToLessons creates a new persistent StreamSubscription 
// without closing the previous ones. This leads to memory leaks and multiple listeners 
// firing simultaneously, causing duplicated logic and unpredictable state.
StreamSubscription? _sub;
void listenToLessons(String courseId) {
  _sub?.cancel();
  _sub = FirebaseFirestore.instance
      .collection('lessons')
      .where('courseId', isEqualTo: courseId)
      .snapshots()
      .listen((snapshot) {
    final lessons = snapshot.docs.map((doc) {
      final data = doc.data();
      data['id'] = doc.id;
      return LessonModel.fromJson(data);
    }).toList();
    print(lessons);
  });
}
