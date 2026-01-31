import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class FirestoreDatasource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  static const String _userCollection = "users";
  static const String _cardCollection = "cards";
  static const String _setCollection = "sets";

  Future<void> saveUser({
    required Map<String, dynamic> userData,
    required String userID,
  }) async {
    final CollectionReference mainUserCollection = _firestore.collection(
      _userCollection,
    );

    try {
      final DocumentReference userDoc = mainUserCollection.doc(userID);

      DocumentSnapshot doc = await userDoc.get();

      if (doc.exists) {
        userDoc.update(userData);
      } else {
        userDoc.set(userData);
      }
    } catch (e) {
      if (kDebugMode) {
        print("Failed to insert user in Firestore: $e");
      }

      throw Exception(e.toString());
    }
  }

  Future<bool> isUserCreated(String userID) async {
    final doc = await _firestore.collection(_userCollection).doc(userID).get();

    return doc.data()?.isNotEmpty ?? false;
  }

  Future<Map<String, dynamic>?> getUserData(String userID) async {
    final CollectionReference mainUserCollection = _firestore.collection(
      _userCollection,
    );
    Map<String, dynamic> userData = {};

    try {
      final DocumentReference userDoc = mainUserCollection.doc(userID);

      DocumentSnapshot doc = await userDoc.get();

      if (doc.exists) {
        userData = doc.data()! as Map<String, dynamic>;
      }

      return userData;
    } catch (e) {
      if (kDebugMode) {
        print("Failed to get user data from Firestore! $e");
      }

      throw Exception(e.toString());
    }
  }

  Future<void> saveToken(String userId, String newToken) async {
    DocumentReference userRef = _firestore
        .collection(_userCollection)
        .doc(userId);

    try {
      await userRef.set({"fcmToken": newToken}, SetOptions(merge: true));
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<String?> getToken(String userId) async {
    try {
      DocumentReference userRef = _firestore
          .collection(_userCollection)
          .doc(userId);

      final DocumentSnapshot userDoc = await userRef.get();

      if (!userDoc.exists) {
        return null;
      }

      final Map<String, dynamic> userData =
          userDoc.data() as Map<String, dynamic>;

      return userData["fcmToken"];
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<void> saveCard({
    required String userId,
    required Map<String, dynamic> card,
  }) async {
    final String? cardId = card["id"];

    if (cardId == null) {
      final DocumentReference<Map<String, dynamic>> docRef = _firestore
          .collection(_userCollection)
          .doc(userId)
          .collection(_cardCollection)
          .doc();

      card["id"] = docRef.id;

      await docRef.set(card);
    } else {
      await FirebaseFirestore.instance
          .collection(_userCollection)
          .doc(userId)
          .collection(_cardCollection)
          .doc(cardId)
          .set(card, SetOptions(merge: true));
    }
  }

  Future<void> deleteCard({
    required String userId,
    required String cardId,
  }) async {
    await _firestore
        .collection(_userCollection)
        .doc(userId)
        .collection(_cardCollection)
        .doc(cardId)
        .delete();
  }

  Future<List<Map<String, dynamic>>> getCards(String userId) async {
    try {
      final collection = FirebaseFirestore.instance
          .collection(_userCollection)
          .doc(userId)
          .collection(_cardCollection);

      final QuerySnapshot snapshot = await collection.get();

      final List<Map<String, dynamic>> cards = snapshot.docs.map((doc) {
        return doc.data() as Map<String, dynamic>;
      }).toList();

      return cards;
    } catch (e) {
      if (kDebugMode) {
        print("Failed to get cards: $e");
      }

      throw Exception(e.toString());
    }
  }

  Future<void> saveSet({
    required String userId,
    required Map<String, dynamic> set,
  }) async {
    final String? setId = set["id"];

    if (setId == null) {
      await _firestore
          .collection(_userCollection)
          .doc(userId)
          .collection(_setCollection)
          .doc()
          .set(set);
    } else {
      await FirebaseFirestore.instance
          .collection(_userCollection)
          .doc(userId)
          .collection(_setCollection)
          .doc(setId)
          .set(set, SetOptions(merge: true));
    }
  }

  Future<void> deleteSet({
    required String userId,
    required String setId,
  }) async {
    await _firestore
        .collection(_userCollection)
        .doc(userId)
        .collection(_setCollection)
        .doc(setId)
        .delete();
  }

  Future<List<Map<String, dynamic>>> getSets(String userId) async {
    try {
      final collection = FirebaseFirestore.instance
          .collection(_userCollection)
          .doc(userId)
          .collection(_setCollection);

      final QuerySnapshot snapshot = await collection.get();

      final List<Map<String, dynamic>> sets = snapshot.docs.map((doc) {
        return doc.data() as Map<String, dynamic>;
      }).toList();

      return sets;
    } catch (e) {
      if (kDebugMode) {
        print("Failed to get card sets: $e");
      }

      throw Exception(e.toString());
    }
  }
}
