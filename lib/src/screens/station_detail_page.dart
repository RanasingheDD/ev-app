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
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() async {
    final s = await svc.getStation(widget.stationId);
    setState(() {
      station = s;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return Scaffold(
        backgroundColor: const Color(0xFF0B0F19),
        appBar: AppBar(
          backgroundColor: const Color(0xFF0E1424),
          elevation: 0,
        ),
        body: const Center(child: CircularProgressIndicator(color: Color(0xFF34D399))),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFF0B0F19),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0E1424),
        elevation: 0,
        centerTitle: true,
        title: Text(
          station!.name,
          style: const TextStyle(
            color: Color(0xFF34D399),
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF34D399)),
          onPressed: () => context.pop(), // pop instead of go to preserve stack
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(
            station!.address,
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
          const SizedBox(height: 12),
          const Text(
            'Chargers',
            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              itemCount: station!.chargers.length,
              itemBuilder: (_, i) {
                final c = station!.chargers[i];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0E1424),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    title: Text(
                      '${c.connector} - ${c.maxPowerKw} kW',
                      style: const TextStyle(color: Colors.white),
                    ),
                    subtitle: Text(
                      'Status: ${c.status}',
                      style: const TextStyle(color: Colors.grey),
                    ),
                    trailing: c.status == 'available'
                        ? ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF34D399),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                            onPressed: () => context.push('/booking/${station!.id}?charger=${c.id}'),
                            child: const Text('Book', style: TextStyle(color: Colors.black)),
                          )
                        : Text(
                            'Occupied',
                            style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
                          ),
                  ),
                );
              },
            ),
          ),
        ]),
      ),
    );
  }
}
