import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../services/mock_service.dart';

class BookingPage extends StatefulWidget {
  final String stationId;
  const BookingPage({super.key, required this.stationId});

  @override
  _BookingPageState createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  DateTime _start = DateTime.now().add(const Duration(hours: 1));
  DateTime _end = DateTime.now().add(const Duration(hours: 2));
  bool _loading = false;
  final MockService svc = MockService();

  void _bookNow() async {
    setState(() => _loading = true);
    final booking = await svc.createBooking(widget.stationId, 'c1', _start, _end);
    setState(() => _loading = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Booking Confirmed')),
    );
    context.go('/home'); // Navigate back to Home
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0F19),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0E1424),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Book Charger',
          style: TextStyle(
            color: Color(0xFF34D399),
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF34D399)),
          onPressed: () => context.go('/home'), // Go back to home
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ListTile(
              tileColor: const Color(0xFF0E1424),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              title: const Text('Start', style: TextStyle(color: Colors.white)),
              subtitle: Text(
                _start.toString(),
                style: const TextStyle(color: Colors.grey),
              ),
              onTap: () async {
                final dt = await showDatePicker(
                  context: context,
                  initialDate: _start,
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 30)),
                  builder: (context, child) {
                    return Theme(
                      data: ThemeData.dark().copyWith(
                        colorScheme: const ColorScheme.dark(
                          primary: Color(0xFF34D399),
                          onPrimary: Colors.black,
                          surface: Color(0xFF0E1424),
                          onSurface: Colors.white,
                        ),
                        dialogBackgroundColor: const Color(0xFF0B0F19),
                      ),
                      child: child!,
                    );
                  },
                );
                if (dt != null) {
                  setState(() => _start =
                      DateTime(dt.year, dt.month, dt.day, _start.hour));
                }
              },
            ),
            const SizedBox(height: 12),
            ListTile(
              tileColor: const Color(0xFF0E1424),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              title: const Text('End', style: TextStyle(color: Colors.white)),
              subtitle: Text(
                _end.toString(),
                style: const TextStyle(color: Colors.grey),
              ),
              onTap: () async {
                final dt = await showDatePicker(
                  context: context,
                  initialDate: _end,
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 30)),
                  builder: (context, child) {
                    return Theme(
                      data: ThemeData.dark().copyWith(
                        colorScheme: const ColorScheme.dark(
                          primary: Color(0xFF34D399),
                          onPrimary: Colors.black,
                          surface: Color(0xFF0E1424),
                          onSurface: Colors.white,
                        ),
                        dialogBackgroundColor: const Color(0xFF0B0F19),
                      ),
                      child: child!,
                    );
                  },
                );
                if (dt != null) {
                  setState(() =>
                      _end = DateTime(dt.year, dt.month, dt.day, _end.hour));
                }
              },
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _loading ? null : _bookNow,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF34D399),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: _loading
                    ? const CircularProgressIndicator(
                        color: Colors.white,
                      )
                    : const Text(
                        'Pay & Confirm',
                        style: TextStyle(
                            color: Colors.black, fontWeight: FontWeight.bold),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
