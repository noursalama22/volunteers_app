class Task {
  String title;
  String description;
  Task({required this.title, required this.description});
}

List<Task> tasks = [
  Task(
    title: 'Data Entry and Record Management',
    description:
        'Enter volunteer and ensure records are accurateand up to date.',
  ),
  Task(
    title: 'Distribute Aid Packages',
    description:
        'Help organize and distribute food and relief packages to families in need.',
  ),
  Task(
    title: 'Assist with English Classes',
    description: 'Help students practice basic English.',
  ),
  Task(title: 'Event Support', description: 'Assist in organizing events.'),
  Task(
    title: 'Health Awareness Support',
    description: 'Help spread health awareness.',
  ),
  Task(title: '', description: ''),
  Task(title: '', description: ''),
];
