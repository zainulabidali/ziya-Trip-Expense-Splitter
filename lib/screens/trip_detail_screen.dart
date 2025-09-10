import 'package:flutter/material.dart';
import '../models/trip.dart';
import 'expenses_tab.dart';
import 'members_tab.dart';
import 'summary_tab.dart';

class TripDetailScreen extends StatelessWidget {
  final Trip trip;
  const TripDetailScreen({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          title: Text(
            trip.name,
            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          centerTitle: true,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(60),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(25),
              ),
              child: const TabBar(
                indicator: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                indicatorSize: TabBarIndicatorSize
                    .tab, // makes indicator match full tab width
                indicatorPadding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ), // adjust spacing
                labelColor: const Color.fromARGB(255, 96, 60, 1),
                unselectedLabelColor: Colors.white,
                tabs: const [
                  Tab(icon: Icon(Icons.money), text: "Expenses"),
                  Tab(icon: Icon(Icons.group), text: "Members"),
                  Tab(icon: Icon(Icons.balance), text: "Summary"),
                ],
              ),
            ),
          ),
        ),
        body: Stack(
          children: [
            // Gradient background
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color.fromARGB(255, 104, 86, 42),
                    Color.fromARGB(255, 166, 111, 2),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
            // Content with rounded container
            Container(
              margin: const EdgeInsets.only(top: 110),
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 255, 255, 255),
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: TabBarView(
                children: [
                  ExpensesTab(trip: trip),
                  MembersTab(trip: trip),
                  SummaryTab(trip: trip),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
