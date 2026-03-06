import 'package:volnuteer/models/place.dart';
import 'package:volnuteer/models/task.dart';

List<Volunteer> volunteers = [
  Volunteer(
    firstName: 'Nour',
    lastLame: 'Ahmed',
    email: 'nour@gmail.com',
    phoneNumber: '0596321478',
    place: places[0],
    task: tasks[0],
    isActive: true,
  ),
  Volunteer(
    firstName: 'Sara',
    lastLame: 'Salem',
    email: 'saraSalem@gmail.com',
    place: places[3],
    phoneNumber: '0568974123',
    task: tasks[1],
    isActive: false,
  ),
  Volunteer(
    firstName: 'Sameer',
    lastLame: 'Mohammed',
    email: 'sameeerM@gmail.com',
    phoneNumber: '0591478623',
    place: places[1],
    task: tasks[1],
    isActive: true,
  ),
];

class Volunteer {
  final String firstName;
  final String lastLame;
  final String email;
  final String phoneNumber;
  final Place place;
  final Task task;
  final bool isActive;

  Volunteer({
    required this.phoneNumber,
    required this.firstName,
    required this.lastLame,
    required this.email,
    required this.place,
    required this.task,
    this.isActive = true,
  });
}
