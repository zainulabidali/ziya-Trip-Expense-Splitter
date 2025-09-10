import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../models/member.dart';
import '../models/trip.dart';
import '../providers/trip_provider.dart';

class AddEditMemberScreen extends StatefulWidget {
  final Trip trip;
  final Member? member;
  const AddEditMemberScreen({super.key, required this.trip, this.member});

  @override
  State<AddEditMemberScreen> createState() => _AddEditMemberScreenState();
}

class _AddEditMemberScreenState extends State<AddEditMemberScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _contactController = TextEditingController();


  @override
  void initState() {
    super.initState();
    if (widget.member != null) {
      _nameController.text = widget.member!.name;
      _contactController.text = widget.member!.contact;
    }
  }

  void _saveMember() {
    if (_formKey.currentState!.validate()) {
      final newMember = Member(
        id: widget.member?.id ?? const Uuid().v4(),
        name: _nameController.text,
        contact: _contactController.text,
      );

      if (widget.member == null) {
        widget.trip.members.add(newMember);
      } else {
        final index =
            widget.trip.members.indexWhere((m) => m.id == widget.member!.id);
        if (index != -1) {
          widget.trip.members[index] = newMember;
        }
      }

      final tripProvider = Provider.of<TripProvider>(context, listen: false);
      tripProvider.updateTrip(widget.trip);

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor:  const Color.fromARGB(255, 104, 86, 42),
        title: Text(
          widget.member == null ? "Add Member" : "Edit Member",
          style: const TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [ const Color.fromARGB(255, 104, 86, 42),Color.fromARGB(255, 173, 120, 5)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              elevation: 6,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _nameController,
                        decoration: InputDecoration(
                          labelText: "Name",
                          prefixIcon: const Icon(Icons.person),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color:  const Color.fromARGB(255, 104, 86, 42),width: 2),
                          ),
                          border: const OutlineInputBorder(),
                        ),
                        validator: (v) =>
                            v == null || v.isEmpty ? "Enter name" : null,
                      ),
                      const SizedBox(height: 15),
                      TextFormField(
                        controller: _contactController,
                        decoration: InputDecoration(
                          labelText: "Contact",
                          prefixIcon: const Icon(Icons.phone),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color:  const Color.fromARGB(255, 104, 86, 42), width: 2),
                          ),
                          border: const OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 25),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor:  const Color.fromARGB(255, 104, 86, 42),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: _saveMember,
                          child: const Text(
                            "Save",
                            style: TextStyle(
                                color: Colors.white, fontSize: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
