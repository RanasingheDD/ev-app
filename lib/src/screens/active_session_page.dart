import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../services/mock_service.dart';
import '../models/session.dart';

class ActiveSessionPage extends StatefulWidget {
  final String sessionId;
  const ActiveSessionPage({super.key, required this.sessionId});
  @override
  _ActiveSessionPageState createState() => _ActiveSessionPageState();
}
class _ActiveSessionPageState extends State<ActiveSessionPage> {
  final MockService svc = MockService();
  Session? session;
  bool loading=true;

  @override
  void initState(){ super.initState(); _load(); }
  void _load() async {
    session = await svc.startSession('booking'); // mock
    setState(()=>loading=false);
  }
  void _stop() async {
    final stopped = await svc.stopSession(widget.sessionId);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Charging stopped')));
    context.go('/home');
  }
  @override
  Widget build(BuildContext context) {
    if (loading) return Scaffold(appBar: AppBar(), body: const Center(child: CircularProgressIndicator()));
    return Scaffold(
      appBar: AppBar(title: const Text('Active Session')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          Text('Session: ${session!.id}'),
          const SizedBox(height: 12),
          Text('Started: ${session!.start}'),
          const SizedBox(height: 12),
          ElevatedButton(onPressed: _stop, child: const Text('Stop Charging'))
        ]),
      ),
    );
  }
}
