import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/model/events.dart';
import 'package:evently_app/model/my_user.dart';

class FirebaseUtils {
  static CollectionReference<MyUser> getUsersCollection() {
    return FirebaseFirestore.instance
        .collection(MyUser.collectionName)
        .withConverter<MyUser>(
          fromFirestore: (snapshot, options) =>
              MyUser.fromJson(snapshot.data()!),
          toFirestore: (user, option) => user.toJson(),
        );
  }

  static Future<void> addUserInFireStore(MyUser myUser) {
    CollectionReference<MyUser> collectionRef = getUsersCollection();

    DocumentReference<MyUser> docRef = collectionRef.doc(myUser.id);
    return docRef.set(myUser);
  }

  static CollectionReference<Event> getEventCollection(){
    return FirebaseFirestore.instance.collection(Event.collectionName).withConverter<Event>(
      fromFirestore:  (snapshot, options){
return Event.fromJson(snapshot.data()!);
      },
              toFirestore: (value, options) {
                return value.toMap();
              },);
  }


  static Future<MyUser?> getUserFromFireStore(String uId) async {
    var doc = await getUsersCollection().doc(uId).get();
    return doc.data();
  }
}
