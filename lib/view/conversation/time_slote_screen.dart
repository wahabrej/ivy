import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../cors/routes/routes_name.dart';
import '../../view_models/voting_screen_provider.dart';
import '../friends_screen/screens/friends_screen.dart';
import '../friends_screen/screens/voting_friend.dart';
import '../widget/custom_drawer.dart';

class TimeSlotScreen extends StatefulWidget {
  const TimeSlotScreen({super.key});

  @override
  _TimeSlotScreenState createState() => _TimeSlotScreenState();
}

class _TimeSlotScreenState extends State<TimeSlotScreen> {
  List<DateTime?> timeSlots = [null, null];

  // Pick date and time
  Future<void> pickDateTime(int index) async {
    DateTime now = DateTime.now();

    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );

    if (pickedDate != null) {
      final TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(now),
      );

      if (pickedTime != null) {
        setState(() {
          timeSlots[index] = DateTime(
            pickedDate.year,
            pickedDate.month,
            pickedDate.day,
            pickedTime.hour,
            pickedTime.minute,
          );
        });
      }
    }
  }

  // Format for UI
  String formatDateTime(DateTime? dt) {
    if (dt == null) return "Uhrzeit wählen";
    return DateFormat("EEEE, dd.MM\nHH:mm 'Uhr'").format(dt);
  }

  @override
  Widget build(BuildContext context) {
    final providerVoting = Provider.of<VotingScreenProvider>(context);
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: const Color(0xffF9F9F9),
      appBar: CustomAppBar(scaffoldKey: scaffoldKey,),
      drawer: const CustomDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            const SizedBox(height: 16),
            Text(
              "Voting",
              style: TextStyle(
                fontFamily: 'PlayfairDisplay',
                fontSize: 34,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              "Wähle die Uhrzeit Optionen aus",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 24),

            // Time slot selection cards
            for (int i = 0; i < timeSlots.length; i++)
              GestureDetector(
                onTap: () => pickDateTime(i),
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.8,
                  height: 80,
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xffF9F3EB),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 5,
                        offset: Offset(2, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        formatDateTime(timeSlots[i]),
                        style: const TextStyle(fontSize: 16),
                      ),
                      const Icon(Icons.edit, color: Colors.black54),
                    ],
                  ),
                ),
              ),

            const SizedBox(height: 24),

            // Save button
            GestureDetector(
              onTap: () {
                if (timeSlots[0] == null || timeSlots[1] == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Bitte beide Zeiten wählen")),
                  );
                  return;
                }

                // Pass DateTime objects directly to provider
                providerVoting.setTimeSlots(timeSlots[0]!, timeSlots[1]!);

                // Get formatted ISO strings without milliseconds for API/navigation
                List<String> formatted = providerVoting.timeSlots;

                print({"timeSlots": formatted});

                Navigator.pushNamed(
                  context,
                  RouteName.votingFriendScreen,
                  arguments: {"timeSlots": formatted},
                );

                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text("Saved: $formatted")));
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xffF9F3EB),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 5,
                      offset: Offset(2, 2),
                    ),
                  ],
                ),
                child: const Text(
                  "Freunde hinzufügen",
                  style: TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
