import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../services/mock_service.dart';
import '../models/station.dart';

class StationDetailPage extends StatefulWidget {
  final String stationId;
  const StationDetailPage({super.key, required this.stationId});
  @override
  _StationDetailPageState createState() => _StationDetailPageState();
}
class _StationDetailPageState extends State<StationDetailPage> {
  final MockService svc = MockService();
  Station? station;
  bool loading=true;
  @override
  void initState(){ super.initState(); _load(); }
  void _load() async {
    final s = await svc.getStation(widget.stationId);
    setState(()=>station=s); setState(()=>loading=false);
  }
  @override
  Widget build(BuildContext context) {
    if (loading) return Scaffold(appBar: AppBar(), body: const Center(child: CircularProgressIndicator()));
    return Scaffold(
      appBar: AppBar(title: Text(station!.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(station!.address, style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 12),
          const Text('Chargers', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ...station!.chargers.map((c)=>Card(
            child: ListTile(
              title: Text('${c.connector} - ${c.maxPowerKw} kW'),
              subtitle: Text('Status: ${c.status}'),
              trailing: ElevatedButton(onPressed: () => context.go('/booking/${station!.id}'), child: const Text('Book')),
            ),
          )),
        ]),
      ),
    );
  }
}
