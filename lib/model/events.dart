import 'package:cloud_firestore/cloud_firestore.dart';

class Event {
  static const String  collectionName = 'Events';

  final String  title;  
  final String  descripton;  
  final String  image;  
  final String  eventName;  
  final String  eventTime;
  final DateTime eventDate;

  Event({required this.title,required this.descripton, required this.image,required this.eventName, required this.eventDate, required this.eventTime});  

    factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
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
        "title":title,
        "descripton": descripton,
        "image": image,
        "eventName": eventName,
        "eventTime": eventTime,
        "eventDate": eventDate,

    };
  }

}