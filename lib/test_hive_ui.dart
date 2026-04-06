import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:tests/models/user.dart';

class TestHiveUi extends StatefulWidget {
  const TestHiveUi({super.key});

  @override
  State<TestHiveUi> createState() => _TestHiveUiState();
}

class _TestHiveUiState extends State<TestHiveUi> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _universtyController = TextEditingController();
  List<User> userList = [];

  void _deleteAllData() {
    final box = Hive.box<User>('userBox');

    box.clear();

    setState(() {
      userList = [];
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('All data deleted!'),
        backgroundColor: Colors.redAccent,
      ),
    );
  }

  void _loadData() {
    final box = Hive.box<User>('userBox');

    setState(() {
      userList = box.values.toList();
    });

    if (userList.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Box is empty!")));
    }
  }

  void _clearData() {
    _firstNameController.clear();
    _lastNameController.clear();
    _ageController.clear();
    _universtyController.clear();
  }

  void _saveData() {
    if (_firstNameController.text.isEmpty ||
        _lastNameController.text.isEmpty ||
        _ageController.text.isEmpty ||
        _universtyController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Zapolnite Vse Polya!'),
          backgroundColor: Colors.red,
        ),
      );
      _clearData();
      return;
    }

    

    final box = Hive.box<User>('userBox');

    bool alreadyExists = box.values.any(
      (user) =>
          user.firstName == _firstNameController.text.trim() &&
          user.lastName == _lastNameController.text.trim(),
    );

    if (alreadyExists) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Такой пользователь уже есть!'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    final newUser = User(
      firstName: _firstNameController.text.trim(),
      lastName: _lastNameController.text.trim(),
      age: int.tryParse(_ageController.text.trim()) ?? 0,
      universty: _universtyController.text.trim(),
    );

    box.add(newUser);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Data saved successfully!'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
    _clearData();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Hive',
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
          centerTitle: true,
          backgroundColor: Colors.cyan,
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsetsGeometry.all(10),
                child: Container(
                  padding: EdgeInsets.only(left: 10, top: 5, bottom: 5),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: TextField(
                    controller: _firstNameController,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'First Name',
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsGeometry.all(10),
                child: Container(
                  padding: EdgeInsets.only(left: 10, top: 5, bottom: 5),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: TextField(
                    controller: _lastNameController,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Last Name',
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsGeometry.all(10),
                child: Container(
                  padding: EdgeInsets.only(left: 10, top: 5, bottom: 5),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: TextField(
                    controller: _ageController,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Age',
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsGeometry.all(10),
                child: Container(
                  padding: EdgeInsets.only(left: 10, top: 5, bottom: 5),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: TextField(
                    controller: _universtyController,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Universty',
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsGeometry.all(10),
                child: ElevatedButton(
                  onPressed: () {
                    _saveData();
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 50),
                    backgroundColor: Colors.cyan,
                    foregroundColor: Colors.white,
                  ),
                  child: Text('Save Data'),
                ),
              ),
              Padding(
                padding: EdgeInsetsGeometry.only(left: 10, right: 10),
                child: ElevatedButton(
                  onPressed: () {
                    _loadData();
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 50),
                    backgroundColor: Colors.cyan,
                    foregroundColor: Colors.white,
                  ),
                  child: Text('Get Data'),
                ),
              ),
              SizedBox(height: 10,),
              if (userList.isNotEmpty)
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: userList.length,
                  itemBuilder: (context, index) {
                    final user = userList[index];
                    return Card(
                      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      child: ListTile(
                        leading: CircleAvatar(child: Text(user.age.toString())),
                        title: Text("${user.firstName} ${user.lastName}"),
                        subtitle: Text(user.universty),
                        trailing: IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            user.delete();
                            _loadData();
                          },
                        ),
                      ),
                    );
                  },
                ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: ElevatedButton(
                  onPressed: _deleteAllData, // Наша новая функция
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    backgroundColor: Colors.red, // Красный цвет для удаления
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('DELETE ALL DATA'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
