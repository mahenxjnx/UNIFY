import 'package:flutter/material.dart';
import '../models/event.dart';

class AddEventScreen extends StatefulWidget {
  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  final _formKey = GlobalKey<FormState>();
  String title = '', date = '', location = '', imageUrl = '', category = '', description = '';
  int attendees = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Event'),
        backgroundColor: const Color(0xFF2B2240),
      ),
      backgroundColor: const Color(0xFF1E1A2A),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Title'),
                onSaved: (v) => title = v ?? '',
                validator: (v) => v == null || v.isEmpty ? 'Enter a title' : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Date (dd/MM/yy)'),
                onSaved: (v) => date = v ?? '',
                validator: (v) => v == null || v.isEmpty ? 'Enter a date' : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Location'),
                onSaved: (v) => location = v ?? '',
                validator: (v) => v == null || v.isEmpty ? 'Enter a location' : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Image URL'),
                onSaved: (v) => imageUrl = v ?? '',
                validator: (v) => v == null || v.isEmpty ? 'Enter an image URL' : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Category'),
                onSaved: (v) => category = v ?? '',
                validator: (v) => v == null || v.isEmpty ? 'Enter a category' : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Description'),
                onSaved: (v) => description = v ?? '',
                validator: (v) => v == null || v.isEmpty ? 'Enter a description' : null,
                maxLines: 2,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Attendees'),
                keyboardType: TextInputType.number,
                onSaved: (v) => attendees = int.tryParse(v ?? '0') ?? 0,
                validator: (v) => v == null || v.isEmpty ? 'Enter number of attendees' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState?.validate() ?? false) {
                    _formKey.currentState?.save();
                    final newEvent = Event(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      title: title,
                      date: date,
                      location: location,
                      imageUrl: imageUrl,
                      category: category,
                      description: description,
                      attendees: attendees,
                    );
                    Navigator.of(context).pop(newEvent);
                  }
                },
                child: const Text('Add Event'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF5A9FDB),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
