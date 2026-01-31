import 'package:flutter/material.dart';
import '../services/firestore_service.dart';
import '../widgets/user_form.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final FirestoreService _service = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add element')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const UserForm(),
            const SizedBox(height: 20),
            Expanded(
              child: StreamBuilder(
                stream: _service.getUsers(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final users = snapshot.data!;

                  return ListView.builder(
                    itemCount: users.length,
                    itemBuilder: (context, index) {
                      return Card(
                        child: ListTile(
                          title: Text(users[index].name),
                          subtitle: Text(users[index].email),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () {
                              _service.deleteUser(users[index].id);
                            },
                          ),
                        ),
                      );
                    },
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