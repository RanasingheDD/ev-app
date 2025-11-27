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
  DateTime _start = DateTime.now().add(const Duration(hours:1));
  DateTime _end = DateTime.now().add(const Duration(hours:2));
  bool _loading=false;
  final MockService svc = MockService();

  void _bookNow() async {
    setState(()=>_loading=true);
    final booking = await svc.createBooking(widget.stationId, 'c1', _start, _end);
    setState(()=>_loading=false);
    // go to QR page or booking details - simplified
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Booked')));
    context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book Charger')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          ListTile(title: Text('Start'), subtitle: Text(_start.toString()), onTap: () async {
            final dt = await showDatePicker(context: context, initialDate: _start, firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days:30)));
            if (dt!=null) setState(()=>_start = DateTime(dt.year, dt.month, dt.day, _start.hour));
          }),
          ListTile(title: Text('End'), subtitle: Text(_end.toString()), onTap: () async {
            final dt = await showDatePicker(context: context, initialDate: _end, firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days:30)));
            if (dt!=null) setState(()=>_end = DateTime(dt.year, dt.month, dt.day, _end.hour));
          }),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: _loading?null:_bookNow, child: _loading?const CircularProgressIndicator():const Text('Pay & Confirm')),
        ]),
      ),
    );
  }
}
