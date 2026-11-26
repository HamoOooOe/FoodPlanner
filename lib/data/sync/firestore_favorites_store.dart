import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/models/meal.dart';
import '../../domain/result.dart';
import 'cloud_favorites_store.dart';
import 'sync_constants.dart';

class FirestoreFavoritesStore implements CloudFavoritesStore {
  FirestoreFavoritesStore([FirebaseFirestore? db])
    : _db = db ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> _col(String uid) =>
      _db.collection('users').doc(uid).collection('favorites');

  Future<T> _wrap<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on FirebaseException catch (e) {
      switch (e.code) {
        case 'unavailable':
        case 'deadline-exceeded':
          throw const Failure.network();
        case 'permission-denied':
          throw const Failure.server('Permission denied by cloud rules.');
        default:
          throw const Failure.server('Cloud sync failed.');
      }
    }
  }

  @override
  Future<Set<String>> listIds(String uid) => _wrap(() async {
    final snap = await _col(uid).get();
    return snap.docs.map((d) => d.id).toSet();
  });

  @override
  Future<List<Meal>> fetchAll(String uid) => _wrap(() async {
    final snap = await _col(uid).get();
    return snap.docs
        .map((d) => Meal.fromJson({...d.data(), 'id': d.id}))
        .toList();
  });

  @override
  Future<void> applyChanges(
    String uid, {
    List<Meal> upserts = const [],
    List<String> deletes = const [],
  }) => _wrap(() async {
    final ops = <void Function(WriteBatch)>[
      for (final m in upserts)
        (b) => b.set(_col(uid).doc(m.id), {
          ...m.toJson()..remove('id'),
          'updatedAt': FieldValue.serverTimestamp(),
        }),
      for (final id in deletes) (b) => b.delete(_col(uid).doc(id)),
    ];
    for (var i = 0; i < ops.length; i += batchLimit) {
      final batch = _db.batch();
      for (final op in ops.skip(i).take(batchLimit)) {
        op(batch);
      }
      await batch.commit();
    }
  });
}
