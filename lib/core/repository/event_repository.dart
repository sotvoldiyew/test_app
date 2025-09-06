import '../datasource/event_db.dart';
import '../models/event_model.dart';


class EventRepository {
  final EventDB db;
  EventRepository(this.db);


  Future<List<Event>> getEvents() => db.getEvents();
  Future<Event> insertEvent(Event event) => db.insertEvent(event);
  Future<int> deleteEvent(int id) => db.deleteEvent(id);
  Future<int> updateEvent(Event event) => db.updateEvent(event);
}