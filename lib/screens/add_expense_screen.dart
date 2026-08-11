import 'package:flutter/material.dart';

class AddExpenseScreen extends StatefulWidget {
  @override
  _AddExpenseScreenState createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  late TextEditingController _amountController;
  late TextEditingController _descriptionController;
  String? _selectedCategory;
  List<String> _splitWith = [];
  final List<String> _friends = ['Alice', 'Bob', 'Charlie'];

  @override
  void initState() {
    super.initState();
    _amountController = TextEditingController();
    _descriptionController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Expense')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _amountController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Amount')),
            TextField(controller: _descriptionController, decoration: const InputDecoration(labelText: 'Description')),
            const Text('Split with'),
            Wrap(
              spacing: 8.0,
              runSpacing: 4.0,
              children: _splitWith.map((friend) => Chip(
                label: Text(friend),
                onDeleted: () => setState(() => _splitWith.remove(friend)),
              )).toList(),
            ),
            ListTile(
              title: const Text('Add person'),
              onTap: () {
                final toAdd = _friends.where((f) => !_splitWith.contains(f)).toList();
                if (toAdd.isNotEmpty) setState(() => _splitWith.add(toAdd.first));
              },
            ),
            ElevatedButton(onPressed: () {}, child: const Text('Add Expense')),
          ],
        ),
      ),
    );
  }
}
