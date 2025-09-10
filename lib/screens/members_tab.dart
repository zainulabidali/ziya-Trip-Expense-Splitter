import 'package:flutter/material.dart';
import '../models/trip.dart';
import '../models/member.dart';
import 'add_edit_member_screen.dart';

class MembersTab extends StatelessWidget {
  final Trip trip;
  const MembersTab({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: trip.members.isEmpty
          ? const Center(child: Text("No members yet"))
          : ListView.builder(
              itemCount: trip.members.length,
              itemBuilder: (ctx, i) {
                final m = trip.members[i];
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.person),
                    title: Text(m.name),
                    subtitle: Text(m.contact),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        trip.members.removeAt(i);
                        // TODO: Save update to Hive via TripProvider
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
              backgroundColor: const Color.fromARGB(255, 104, 86, 42),
  
        child: const Icon(Icons.add,color: Colors.white),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddEditMemberScreen(trip: trip),
            ),
          );
        },
      ),
    );
  }
}
