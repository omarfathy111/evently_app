import 'package:evently_app/firebase_utils.dart';
import 'package:evently_app/model/events.dart';
import 'package:evently_app/providers/home_provider.dart';
import 'package:evently_app/screens/widgets/dialog_utils.dart';
import 'package:evently_app/screens/widgets/event_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EventsListSection extends StatefulWidget {
  const EventsListSection({super.key});

  @override
  State<EventsListSection> createState() => _EventsListSectionState();
}

class _EventsListSectionState extends State<EventsListSection> {
  List<Event> events = [];
  bool isLoading = true;
  int? _lastTabIndex;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final tabIndex = Provider.of<HomeProvider>(context).tabIndex;
    if (tabIndex != _lastTabIndex) {
      _lastTabIndex = tabIndex;
      getEvents(tabIndex);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (events.isEmpty) {
      return const Center(child: Text('No events found.'));
    }
    return ListView.separated(
      itemCount: events.length,
      itemBuilder: (context, index) => EventItem(event: events[index]),
      separatorBuilder: (context, index) => const SizedBox(height: 16),
    );
  }

  Future<void> getEvents(int id) async {
    setState(() => isLoading = true);
    try {
      var collection = FirebaseUtils.getEventCollection();
      var data = await collection.where('id', isEqualTo: id).get();
      if (!mounted) return;
      setState(() {
        events = data.docs.map((doc) => doc.data()).toList();
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => isLoading = false);
      DialogUtils.showMessage(context: context, message: 'error');
    }
  }
}