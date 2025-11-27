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
        appBar: AppBar(backgroundColor: const Color(0xFF0E1424), elevation: 0),
        body: const Center(
          child: CircularProgressIndicator(color: Color(0xFF34D399)),
        ),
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
          onPressed: () => context.go('/home'),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Address
              Text(
                station!.address,
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
              const SizedBox(height: 12),

              // Owner details
              Card(
                color: const Color(0xFF0E1424),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Colors.grey,
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  title: Text(
                    station!.ownerName,
                    style: const TextStyle(color: Colors.white),
                  ),
                  subtitle: Text(
                    'Phone: ${station!.mobile}',
                    style: const TextStyle(color: Colors.grey),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Station photos (placeholder)
              const Text(
                'Photos',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 150,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: List.generate(3, (index) {
                    return Container(
                      width: 200,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: Colors.grey[800],
                        borderRadius: BorderRadius.circular(12),
                        image: const DecorationImage(
                          image: NetworkImage(
                            'https://via.placeholder.com/200x150.png?text=Station+Photo',
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 12),

              // Payment/charging fees
              const Text(
                'Payment / Charging Fees',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Card(
                color: const Color(0xFF0E1424),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /* Text(
                        'Base Fee: \$${station!.baseFee.toStringAsFixed(2)}',
                        style: const TextStyle(color: Colors.white),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Per kWh: \$${station!.perKwh.toStringAsFixed(2)}',
                        style: const TextStyle(color: Colors.white),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Additional Fees: \$${station!.additionalFees.toStringAsFixed(2)}',
                        style: const TextStyle(color: Colors.white),
                      ),*/
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Chargers
              const Text(
                'Chargers',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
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
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              onPressed: () => context.push(
                                '/booking/${station!.id}?charger=${c.id}',
                              ),
                              child: const Text(
                                'Book',
                                style: TextStyle(color: Colors.black),
                              ),
                            )
                          : const Text(
                              'Occupied',
                              style: TextStyle(
                                color: Colors.redAccent,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
