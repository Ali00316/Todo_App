class Todo{
  int? id;
  late final String title;
  DateTime? creationDate;
  bool? isChecked;

  // Constructor

  Todo({
    required this.id,
    required this.title,
    required this.creationDate,
    required this.isChecked,
  });
  // To save this data in data base we will convert it into map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'creationDate': creationDate.toString(), // SQFLITE don't support DateTime that's why we are converting it into string.
      'isChecked': isChecked!? 1 : 0, // It doesn't support bool function, that's why we are converting it into int.
    };
  }
  // for debugging only
  @override
  String toString() {
    // TODO: implement toString
    return 'Todo{id: $id, title: $title, creationDate: $creationDate, isChecked: $isChecked}';
  }


}