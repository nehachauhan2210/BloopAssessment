import '../models/collection.dart';
import '../models/collection_section.dart';

class CollectionFirestoreService {
  Future<List<CollectionModel>> fetchCollections() async {
    // Mocking Firestore delay
    await Future.delayed(const Duration(seconds: 1));
    
    return [
      CollectionModel(
        id: '1',
        title: 'Introduction to Flutter',
        description: 'Learn the basics of Flutter development.',
        coverImageUrl: 'https://picsum.photos/seed/picsum/200/300',
        creatorId: 'user_1',
        isPremium: false,
        sectionCount: 3,
        createdAt: DateTime.now(),
      ),
      CollectionModel(
        id: '2',
        title: 'Advanced Riverpod',
        description: 'Master state management with Riverpod.',
        coverImageUrl: 'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?q=80&w=2070&auto=format&fit=crop',
        creatorId: 'user_1',
        isPremium: true,
        sectionCount: 2,
        createdAt: DateTime.now(),
      ),
    ];
  }

  Future<List<CollectionSectionModel>> fetchSections(String collectionId) async {
    await Future.delayed(const Duration(seconds: 1));
    
    if (collectionId == '1') {
      return [
        const CollectionSectionModel(id: 's1', collectionId: '1', title: 'Getting Started', order: 1, contentCount: 5),
        const CollectionSectionModel(id: 's2', collectionId: '1', title: 'Widgets Basics', order: 2, contentCount: 8),
        const CollectionSectionModel(id: 's3', collectionId: '1', title: 'State Management', order: 3, contentCount: 12),
      ];
    } else {
      return [
        const CollectionSectionModel(id: 's4', collectionId: '2', title: 'Providers Deep Dive', order: 1, contentCount: 6),
        const CollectionSectionModel(id: 's5', collectionId: '2', title: 'Auto-disposal and Scoping', order: 2, contentCount: 4),
      ];
    }
  }
}
