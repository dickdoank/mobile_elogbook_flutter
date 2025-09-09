import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/features/konsulen/research/presentation/view_model/research_konsulen_model.dart';
import 'package:urolog/features/konsulen/research/presentation/view_model/research_view_model.dart';
import 'package:urolog/gen/assets.gen.dart';
import 'package:urolog/utils/di.dart';

class ResearchScreenKonsulen extends StatefulWidget {
  const ResearchScreenKonsulen({super.key});

  @override
  State<ResearchScreenKonsulen> createState() => _ResearchScreenKonsulenState();
}

class _ResearchScreenKonsulenState extends State<ResearchScreenKonsulen> {
  final ResearchViewModelKonsulen _viewModel = ResearchViewModelKonsulen();
  int? _expandedSection;
  int? _konsulenId;

  @override
  void initState() {
    super.initState();
    // Ambil konsulenId dari local storage
    _konsulenId = appData.read(kKeyKonsulenId);

    if (_konsulenId == null) {
      log("⚠️ konsulenId NULL - kemungkinan login bukan sebagai konsulen");
    } else {
      log("✅ konsulenId berhasil ditemukan: $_konsulenId");
      _viewModel.fetchResearch(_konsulenId!);
    }
  }

  final List<ActiveResearchModel> assessments = [
    ActiveResearchModel(
      title: 'Active Research',
      date: 'Last entry: 10 April, 2025',
      status: 0,
      users: [],
    ),
    ActiveResearchModel(
      title: 'Completed Research',
      date: 'Last entry: 10 April, 2025',
      status: 1,
      users: [],
    ),
  ];

  Color getUserCardColor(int status) {
    switch (status) {
      case 0:
        return Colors.yellow.shade200;
      case 1:
        return Colors.blue.shade200;
      case 2:
        return Colors.red.shade200;
      default:
        return Colors.grey.shade200;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Research'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: AnimatedBuilder(
        animation: _viewModel,
        builder: (context, _) {
          if (_viewModel.isLoading) {
            log("inside loading build");
            return const Center(child: CircularProgressIndicator());
          }

          final researches = _viewModel.response.data;
          log("📊 Total research fetched = ${researches.length}");

          for (var r in researches) {
            log(
              "👀 Research #${r.id} "
              "Agent=${r.agentOfChangeName}, "
              "Status=${r.latestHistoryStatusName}",
            );
          }

          return SingleChildScrollView(
            child: Column(
              children:
                  assessments.map((assessment) {
                    final isExpanded = _expandedSection == assessment.status;

                    return Column(
                      children: [
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _expandedSection =
                                  isExpanded ? null : assessment.status;
                            });
                          },
                          child: Card(
                            color:
                                (assessment.status == 0)
                                    ? const Color(0xFFFFF1C7)
                                    : (assessment.status == 1)
                                    ? const Color(0xFFBCDDFF)
                                    : const Color(0xFFE3E5E7),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            elevation: 0,
                            child: Stack(
                              children: [
                                Positioned(
                                  left: 0,
                                  top: 0,
                                  child: SizedBox(
                                    child: Shimmer.fromColors(
                                      baseColor: Colors.white.withValues(
                                        alpha: 0.6,
                                      ),
                                      highlightColor: Colors.white,
                                      child: Opacity(
                                        opacity: 1,
                                        child: Image.asset(
                                          Assets.images.backgroundListview.path,
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(
                                    left: 16.h,
                                    right: 18.w,
                                    bottom: 12.h,
                                    top: 16.h,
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
                                            assessment.title,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(assessment.date),
                                        ],
                                      ),
                                      Icon(
                                        isExpanded
                                            ? Icons.keyboard_arrow_up
                                            : Icons.keyboard_arrow_down,
                                        size: 28,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (isExpanded)
                          Column(
                            children:
                                researches.map((user) {
                                  return GestureDetector(
                                    onTap: () {
                                      nav.toResearchDetailKonsulen(
                                        assessment.status,
                                      );
                                    },
                                    child: Container(
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 16.0,
                                        vertical: 6,
                                      ),
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: getUserCardColor(
                                          assessment.status,
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                        boxShadow: [
                                          BoxShadow(
                                            blurRadius: 5,
                                            color: Colors.grey.withValues(
                                              alpha: 0.2,
                                            ),
                                          ),
                                        ],
                                      ),
                                      child: ListTile(
                                        leading: CircleAvatar(
                                          backgroundColor: Colors.grey.shade300,
                                          child: Text(
                                            (user
                                                        .agentOfChangeName
                                                        ?.isNotEmpty ??
                                                    false)
                                                ? user.agentOfChangeName![0]
                                                : "?",
                                            style: const TextStyle(
                                              color: Colors.black,
                                            ),
                                          ),
                                        ),
                                        title: Text(
                                          user.agentOfChangeName ?? "-",
                                        ),
                                        subtitle: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text("ID: ${user.id}"),
                                            Text(
                                              "Status: ${user.latestHistoryStatusName ?? "-"}",
                                            ),
                                          ],
                                        ),
                                        trailing: const Icon(
                                          Icons.chevron_right,
                                        ),
                                      ),
                                    ),
                                  );
                                }).toList(),
                          ),
                      ],
                    );
                  }).toList(),
            ),
          );
        },
      ),
    );
  }
}
