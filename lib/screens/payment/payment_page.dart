import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PaymentPage extends StatefulWidget {
  final String applicationId;

  const PaymentPage({
    super.key,
    required this.applicationId,
  });

  @override
  State<PaymentPage> createState() =>
      _PaymentPageState();
}

class _PaymentPageState
    extends State<PaymentPage> {

  String selectedMethod = "UPI";

  final internshipFee = 1500.0;
  final gst = 270.0;

  @override
  Widget build(BuildContext context) {

    final total = internshipFee + gst;

    return Scaffold(
      appBar: AppBar(
        backgroundColor:
        const Color(0xFFFF6B6B),
        title: const Text(
          "Internship Payment",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Center(
          child: Container(
            constraints:
            const BoxConstraints(
              maxWidth: 900,
            ),
            child: Column(
              children: [

                Text(
                  "Complete Your Payment",
                  style:
                  GoogleFonts.poppins(
                    fontSize: 30,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 30),

                Card(
                  shape:
                  RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(
                      20,
                    ),
                  ),
                  child: Padding(
                    padding:
                    const EdgeInsets.all(
                      20,
                    ),
                    child: Column(
                      children: [

                        _row(
                          "Application ID",
                          widget.applicationId,
                        ),

                        _row(
                          "Duration",
                          "3 Months",
                        ),

                        _row(
                          "Internship Fee",
                          "₹1500",
                        ),

                        _row(
                          "GST (18%)",
                          "₹270",
                        ),

                        const Divider(),

                        _row(
                          "Total",
                          "₹1770",
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                Card(
                  shape:
                  RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(
                      20,
                    ),
                  ),
                  child: Padding(
                    padding:
                    const EdgeInsets.all(
                      20,
                    ),
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                      children: [

                        Text(
                          "Select Payment Method",
                          style:
                          GoogleFonts
                              .poppins(
                            fontSize: 20,
                            fontWeight:
                            FontWeight
                                .bold,
                          ),
                        ),

                        const SizedBox(
                            height: 20),

                        RadioListTile(
                          value: "UPI",
                          groupValue:
                          selectedMethod,
                          title:
                          const Text(
                            "UPI",
                          ),
                          onChanged:
                              (value) {
                            setState(() {
                              selectedMethod =
                              value!;
                            });
                          },
                        ),

                        RadioListTile(
                          value:
                          "Credit Card",
                          groupValue:
                          selectedMethod,
                          title:
                          const Text(
                            "Credit Card",
                          ),
                          onChanged:
                              (value) {
                            setState(() {
                              selectedMethod =
                              value!;
                            });
                          },
                        ),

                        RadioListTile(
                          value:
                          "Debit Card",
                          groupValue:
                          selectedMethod,
                          title:
                          const Text(
                            "Debit Card",
                          ),
                          onChanged:
                              (value) {
                            setState(() {
                              selectedMethod =
                              value!;
                            });
                          },
                        ),

                        RadioListTile(
                          value:
                          "Net Banking",
                          groupValue:
                          selectedMethod,
                          title:
                          const Text(
                            "Net Banking",
                          ),
                          onChanged:
                              (value) {
                            setState(() {
                              selectedMethod =
                              value!;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    style:
                    ElevatedButton
                        .styleFrom(
                      backgroundColor:
                      const Color(
                        0xFFFF6B6B,
                      ),
                    ),
                    onPressed: () {

                      ScaffoldMessenger
                          .of(context)
                          .showSnackBar(
                        SnackBar(
                          content: Text(
                            "Proceeding with $selectedMethod payment...",
                          ),
                        ),
                      );
                    },
                    child: Text(
                      "Pay ₹${total.toStringAsFixed(0)}",
                      style:
                      const TextStyle(
                        color:
                        Colors.white,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _row(
      String title,
      String value,
      ) {
    return Padding(
      padding:
      const EdgeInsets.symmetric(
        vertical: 8,
      ),
      child: Row(
        children: [

          Expanded(
            child: Text(title),
          ),

          Text(
            value,
            style: const TextStyle(
              fontWeight:
              FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}