import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import '../../config/api.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/status_chip.dart';

class PaymentsScreen extends StatefulWidget {
  const PaymentsScreen({super.key});

  @override
  State<PaymentsScreen> createState() => _PaymentsScreenState();
}

class _PaymentsScreenState extends State<PaymentsScreen> {
  List<dynamic> _payments = [];
  bool _isLoading = true;
  Map<String, dynamic>? _household;

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    final token = Provider.of<AuthProvider>(context, listen: false).token;
    try {
      final householdRes = await http.get(
        Uri.parse(ApiConfig.myHousehold),
        headers: {'Authorization': 'Bearer $token'},
      );
      final householdData = jsonDecode(householdRes.body);
      if (householdData['status'] == 'success') {
        _household = householdData['data'];
        final paymentsRes = await http.get(
          Uri.parse('${ApiConfig.payments}/household/${_household!['id']}'),
          headers: {'Authorization': 'Bearer $token'},
        );
        final paymentsData = jsonDecode(paymentsRes.body);
        if (mounted && paymentsData['status'] == 'success') {
          setState(() {
            _payments = paymentsData['data'];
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

  double get _totalOutstanding {
    return _payments
        .where((p) => p['status'] == 'unpaid' || p['status'] == 'pending')
        .fold(0.0, (sum, p) => sum + double.parse(p['amount'].toString()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
        title: const Text(
          'Payments',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFF1B5E20)))
          : RefreshIndicator(
              onRefresh: _fetchData,
              color: const Color(0xFF1B5E20),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Outstanding Balance Banner
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      color: const Color(0xFF1B5E20),
                      child: Column(
                        children: [
                          const Text(
                            'Outstanding Balance',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white70,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'RWF ${_totalOutstanding.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Payment History
                    const Padding(
                      padding: EdgeInsets.all(16),
                      child: Text(
                        'Payment History',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1A1A1A),
                        ),
                      ),
                    ),

                    if (_payments.isEmpty)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.all(24),
                          child: Text(
                            'No payments yet',
                            style: TextStyle(color: Color(0xFF6B7280)),
                          ),
                        ),
                      )
                    else
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: _payments.length,
                        itemBuilder: (context, index) {
                          final payment = _payments[index];
                          return GestureDetector(
                            onTap: () => showDialog(
                              context: context,
                              builder: (_) => _PaymentDetailDialog(
                                payment: payment,
                                onSuccess: _fetchData,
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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        payment['reference'] != null &&
                                                payment['reference']
                                                    .toString()
                                                    .isNotEmpty
                                            ? payment['reference']
                                            : 'Invoice #${payment['id']}',
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF1A1A1A),
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        payment['status'] == 'paid'
                                            ? 'Paid on ${payment['paid_at'].toString().split(' ')[0]}'
                                            : payment['status'] == 'pending'
                                                ? 'Awaiting approval'
                                                : 'Tap to pay',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF6B7280),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        'RWF ${double.parse(payment['amount'].toString()).toStringAsFixed(0)}',
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                          color: Color(0xFF1B5E20),
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      StatusChip(status: payment['status']),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
    );
  }
}

class _PaymentDetailDialog extends StatefulWidget {
  final Map<String, dynamic> payment;
  final VoidCallback onSuccess;

  const _PaymentDetailDialog({
    required this.payment,
    required this.onSuccess,
  });

  @override
  State<_PaymentDetailDialog> createState() => _PaymentDetailDialogState();
}

class _PaymentDetailDialogState extends State<_PaymentDetailDialog> {
  final _referenceController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _referenceController.dispose();
    super.dispose();
  }

  Future<void> _submitReference() async {
    if (_referenceController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your payment reference')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final token = Provider.of<AuthProvider>(context, listen: false).token;

      final response = await http.put(
        Uri.parse('${ApiConfig.payments}/${widget.payment['id']}'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'amount': widget.payment['amount'],
          'method': 'mobile-money',
          'reference': _referenceController.text,
          'status': 'pending',
          'paid_at': null,
        }),
      );

      final data = jsonDecode(response.body);

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              data['status'] == 'success'
                  ? 'Payment reference submitted! Awaiting admin approval.'
                  : data['message'],
            ),
            backgroundColor: data['status'] == 'success'
                ? const Color(0xFF2E7D32)
                : const Color(0xFFC62828),
          ),
        );
        if (data['status'] == 'success') {
          widget.onSuccess();
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Something went wrong')),
        );
      }
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final payment = widget.payment;
    final isPaid = payment['status'] == 'paid';
    final isPending = payment['status'] == 'pending';

    return AlertDialog(
      title: Text(
        'Invoice #${payment['id']}',
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Payment Details
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  _buildRow('Amount',
                      'RWF ${double.parse(payment['amount'].toString()).toStringAsFixed(0)}'),
                  _buildRow('Method', payment['method'] ?? 'Mobile Money'),
                  _buildRow('Status', null, chip: payment['status']),
                  if (payment['reference'] != null &&
                      payment['reference'].toString().isNotEmpty)
                    _buildRow('Reference', payment['reference']),
                  if (payment['paid_at'] != null)
                    _buildRow('Paid At',
                        payment['paid_at'].toString().split(' ')[0]),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Show reference input only if unpaid
            if (!isPaid && !isPending) ...[
              const Text(
                'Submit Payment Reference',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1A1A1A),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'After paying via Mobile Money, enter your transaction reference below.',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF6B7280),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _referenceController,
                decoration: InputDecoration(
                  labelText: 'Payment Reference',
                  hintText: 'e.g. MM123456',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(
                      color: Color(0xFF1B5E20),
                      width: 2,
                    ),
                  ),
                ),
              ),
            ],

            // Pending message
            if (isPending) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF8E1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.access_time, color: Color(0xFFF57F17), size: 16),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Your payment reference has been submitted and is awaiting admin approval.',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFFF57F17),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            // Paid message
            if (isPaid) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.check_circle, color: Color(0xFF2E7D32), size: 16),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'This payment has been confirmed and approved.',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF2E7D32),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text(
            'Close',
            style: TextStyle(color: Color(0xFF6B7280)),
          ),
        ),
        if (!isPaid && !isPending)
          ElevatedButton(
            onPressed: _isLoading ? null : _submitReference,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1B5E20),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: _isLoading
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Text('Submit Reference'),
          ),
      ],
    );
  }

  Widget _buildRow(String label, String? value, {String? chip}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF6B7280),
            ),
          ),
          chip != null
              ? StatusChip(status: chip)
              : Text(
                  value ?? '-',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
        ],
      ),
    );
  }
}