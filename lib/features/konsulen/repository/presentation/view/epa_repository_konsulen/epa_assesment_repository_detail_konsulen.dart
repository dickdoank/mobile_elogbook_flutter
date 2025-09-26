import 'package:flutter/material.dart';
import 'package:urolog/features/ppds/epa_assessment/model/procedure_group_action_response_model.dart';

class EpaAssesmentRepositoryDetailKonsulen extends StatelessWidget {
  final int epaAssesmentId;
  final DataProcedureGroup group;

  const EpaAssesmentRepositoryDetailKonsulen({
    super.key,
    required this.epaAssesmentId,
    required this.group,
  });

  @override
  Widget build(BuildContext context) {
    final actions = group.tindakan;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(group.nama),
        backgroundColor: const Color(0xFF0A4283),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child:
            actions.isEmpty
                ? const Center(child: Text('Tidak ada tindakan.'))
                : ListView.builder(
                  itemCount: actions.length,
                  itemBuilder: (context, index) {
                    final a = actions[index];
                    return Container(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 18,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Bullet/icon kiri (opsional)
                          const Icon(Icons.medical_services_outlined),
                          const SizedBox(width: 12),
                          // Title & subtitle
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  a.nama,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                if (a.deskripsi.isNotEmpty) ...[
                                  const SizedBox(height: 4),
                                  Text(
                                    a.deskripsi,
                                    style: TextStyle(
                                      color: Colors.grey.shade700,
                                      height: 1.3,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Icon(Icons.arrow_forward_ios, size: 18),
                        ],
                      ),
                    );
                  },
                ),
      ),
    );
  }
}
