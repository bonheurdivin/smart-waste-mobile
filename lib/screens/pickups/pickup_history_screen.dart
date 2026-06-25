import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import '../../config/api.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/status_chip.dart';
import 'pickup_detail_screen.dart';

class PickupHistoryScreen extends StatefulWidget {
  const PickupHistoryScreen({super.key});

  @override
  State<PickupHistoryScreen> createState() => _PickupHistoryScreenState();
}

class _PickupHistoryScreenState extends State<PickupHistoryScreen> {
  List<dynamic> _pickups = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchPickups();
  }

  Future<void> _fetchPickups() async {
    final token = Provider.of<AuthProvider>(context, listen: false).token;
    try {
      // First get household
      final householdRes = await http.get(
        Uri.parse(ApiConfig.myHousehold),
        headers: {'Authorization': 'Bearer $token'},
      );
      final householdData = jsonDecode(householdRes.body);

      if (householdData['status'] == 'success') {
          final householdID = householdData['data']['id'];

        // Then get pickups by household ID
        final response = await http.get(
          Uri.parse(ApiConfig.pickupsByHousehold(householdID)),
          headers: {'Authorization': 'Bearer $token'},
        );
        final data = jsonDecode(response.body);
        if (mounted && data['status'] == 'success') {
          setState(() {
            _pickups = data['data'];
            _isLoading = false;
          });
        }
      } else {
          setState(() => _isLoading = false);
      }
      
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
        title: const Text(
          'Pickup History',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFF1B5E20)))
          : _pickups.isEmpty
              ? const Center(
                  child: Text('No pickups yet',
                      style: TextStyle(color: Color(0xFF6B7280))))
              : RefreshIndicator(
                  onRefresh: _fetchPickups,
                  color: const Color(0xFF1B5E20),
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _pickups.length,
                    itemBuilder: (context, index) {
                      final pickup = _pickups[index];
                      return GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                PickupDetailScreen(pickup: pickup),
                          ),
                        ),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Pickup on ${pickup['scheduled_at']?.toString().split(' ')[0] ?? '-'}',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF1A1A1A),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Worker: ${pickup['worker_name'] ?? 'Unassigned'}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF6B7280),
                                    ),
                                  ),
                                ],
                              ),
                              StatusChip(
                                  status: pickup['status'] ?? 'scheduled'),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}