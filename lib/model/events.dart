import 'package:cloud_firestore/cloud_firestore.dart';

class Event {
  static const String  collectionName = 'Events';

   String  eventId;
    int categoryId;
  final String  title;  
  final String  descripton;  
  final String  image;  
  final String  eventName;  
  final String  eventTime;
  final DateTime eventDate;

  Event({ this.eventId = '',required this.categoryId, required this.title,required this.descripton, required this.image,required this.eventName, required this.eventDate, required this.eventTime});  

    factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      eventId: json['eventId'],
      categoryId: json['categoryId'],
      title: json['title'],
      descripton: json['descripton'],
      image: json['image'],
      eventName: json['eventName'] ,
      eventTime: json['eventTime'],
      eventDate: (json['eventDate'] as Timestamp).toDate(),
    );

    }


   Map<String,dynamic> toMap(){
    return {
        "eventId": eventId,
        "categoryId": categoryId,
        "title":title,
        "descripton": descripton,
        "image": image,
        "eventName": eventName,
        "eventTime": eventTime,
        "eventDate": eventDate,

    };
  }

}