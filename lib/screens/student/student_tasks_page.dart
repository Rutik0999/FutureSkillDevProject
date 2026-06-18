import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() =>
      _TasksPageState();
}

class _TasksPageState
    extends State<TasksPage> {

  final githubController =
  TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),

      appBar: AppBar(
        backgroundColor:
        const Color(0xFF111827),
        title: const Text(
          "Internship Tasks",
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [

            Text(
              "My Assigned Tasks",
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            _taskCard(
              title:
              "Task 1 - Flutter Login UI",
              dueDate:
              "15 June 2026",
              status: "Completed",
              progress: 1.0,
              color: Colors.green,
            ),

            _taskCard(
              title:
              "Task 2 - Dashboard Design",
              dueDate:
              "20 June 2026",
              status: "In Progress",
              progress: 0.7,
              color: Colors.orange,
            ),

            _taskCard(
              title:
              "Task 3 - API Integration",
              dueDate:
              "25 June 2026",
              status: "Pending",
              progress: 0.2,
              color: Colors.red,
            ),

            const SizedBox(height: 30),

            Text(
              "Project Submission",
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Container(
              padding:
              const EdgeInsets.all(
                20,
              ),
              decoration: BoxDecoration(
                color:
                const Color(0xFF1E293B),
                borderRadius:
                BorderRadius.circular(
                  20,
                ),
              ),
              child: Column(
                children: [

                  TextField(
                    controller:
                    githubController,
                    decoration:
                    InputDecoration(
                      hintText:
                      "GitHub Repository Link",
                      prefixIcon:
                      const Icon(
                        Icons.link,
                      ),
                      border:
                      OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(
                          15,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(
                      height: 20),

                  Container(
                    height: 120,
                    width:
                    double.infinity,
                    decoration:
                    BoxDecoration(
                      border:
                      Border.all(
                        color: Colors
                            .white24,
                      ),
                      borderRadius:
                      BorderRadius.circular(
                        15,
                      ),
                    ),
                    child: const Center(
                      child: Column(
                        mainAxisAlignment:
                        MainAxisAlignment.center,
                        children: [

                          Icon(
                            Icons
                                .cloud_upload,
                            size: 50,
                          ),

                          SizedBox(
                              height: 10),

                          Text(
                            "Upload Project ZIP",
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(
                      height: 25),

                  SizedBox(
                    width:
                    double.infinity,
                    height: 55,
                    child:
                    ElevatedButton(
                      style:
                      ElevatedButton.styleFrom(
                        backgroundColor:
                        const Color(
                          0xFFFF6B6B,
                        ),
                      ),
                      onPressed: () {

                        ScaffoldMessenger
                            .of(
                            context)
                            .showSnackBar(
                          const SnackBar(
                            content:
                            Text(
                              "Project Submitted Successfully",
                            ),
                          ),
                        );
                      },
                      child:
                      const Text(
                        "SUBMIT PROJECT",
                        style:
                        TextStyle(
                          color:
                          Colors
                              .white,
                          fontWeight:
                          FontWeight
                              .bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            Text(
              "Mentor Remarks",
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Container(
              width: double.infinity,
              padding:
              const EdgeInsets.all(
                20,
              ),
              decoration: BoxDecoration(
                color:
                const Color(0xFF1E293B),
                borderRadius:
                BorderRadius.circular(
                  20,
                ),
              ),
              child: const Text(
                "Good progress. Improve API integration and add proper error handling before final submission.",
                style: TextStyle(
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _taskCard({
    required String title,
    required String dueDate,
    required String status,
    required double progress,
    required Color color,
  }) {
    return Container(
      margin:
      const EdgeInsets.only(
        bottom: 15,
      ),
      padding:
      const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color:
        const Color(0xFF1E293B),
        borderRadius:
        BorderRadius.circular(
          20,
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [

          Row(
            children: [

              Expanded(
                child: Text(
                  title,
                  style:
                  GoogleFonts
                      .poppins(
                    fontSize: 18,
                    fontWeight:
                    FontWeight
                        .bold,
                  ),
                ),
              ),

              Chip(
                label:
                Text(status),
                backgroundColor:
                color,
              ),
            ],
          ),

          const SizedBox(height: 10),

          Text(
            "Due Date: $dueDate",
          ),

          const SizedBox(height: 15),

          LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            borderRadius:
            BorderRadius.circular(
              10,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            "${(progress * 100).toInt()}% Completed",
          ),
        ],
      ),
    );
  }
}