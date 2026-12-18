import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Name & Age App',
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

// Ek person ka data (naam aur umar)
class Person {
  final String name;
  final int age;

  Person(this.name, this.age);
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final nameController = TextEditingController();
  final ageController = TextEditingController();

  // Yahan saare log save hote hain
  final List<Person> people = [];

  void addPerson() {
    final name = nameController.text.trim();
    final age = int.tryParse(ageController.text.trim());

    // Check: naam khali na ho aur age sahi number ho
    if (name.isEmpty || age == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Naam aur sahi age dono likhein')),
      );
      return;
    }

    setState(() {
      people.add(Person(name, age));
    });

    // Fields khali kar do
    nameController.clear();
    ageController.clear();
    FocusScope.of(context).unfocus();
  }

  void deletePerson(int index) {
    setState(() {
      people.removeAt(index);
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Name & Age App'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Naam ka field
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Naam',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            // Age ka field (sirf numbers)
            TextField(
              controller: ageController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Age',
                prefixIcon: Icon(Icons.cake),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            // Add button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: addPerson,
                icon: const Icon(Icons.add),
                label: const Text('Add', style: TextStyle(fontSize: 18)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // List
            Expanded(
              child: people.isEmpty
                  ? const Center(
                      child: Text(
                        'Abhi koi naam add nahi hua',
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                    )
                  : ListView.builder(
                      itemCount: people.length,
                      itemBuilder: (context, index) {
                        final person = people[index];
                        return Card(
                          child: ListTile(
                            leading: CircleAvatar(
                              child: Text(person.name[0].toUpperCase()),
                            ),
                            title: Text(person.name),
                            subtitle: Text('Age: ${person.age}'),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => deletePerson(index),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}