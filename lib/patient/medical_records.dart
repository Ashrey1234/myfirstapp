import 'package:flutter/material.dart';
import 'shared_drawer.dart';

class MedicalRecordsPage extends StatelessWidget {
  final String userName;
  final String userEmail;

  const MedicalRecordsPage({
    Key? key,
    required this.userName,
    required this.userEmail,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Medical Records"),
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      drawer: SharedPatientDrawer(
        userName: userName,
        userEmail: userEmail,
        currentPage: "medical_records",
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.blue.shade400,
              Colors.teal.shade300,
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: EdgeInsets.all(20),
            children: [
              // Header
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.green.shade700,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.medical_services,
                        size: 30,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Medical Records",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue.shade700,
                            ),
                          ),
                          Text(
                            "Your health history",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              // Medical Records List
              _buildRecordCard(
                icon: Icons.science,
                iconColor: Colors.purple,
                title: "Blood Test Results",
                date: "15/12/2024",
                description: "Complete blood count and metabolic panel",
                status: "Normal",
                statusColor: Colors.green,
              ),
              _buildRecordCard(
                icon: Icons.favorite,
                iconColor: Colors.red,
                title: "ECG Report",
                date: "10/12/2024",
                description: "Electrocardiogram test results",
                status: "Normal",
                statusColor: Colors.green,
              ),
              _buildRecordCard(
                icon: Icons.medication,
                iconColor: Colors.orange,
                title: "Prescription",
                date: "08/12/2024",
                description: "Antibiotics for respiratory infection",
                status: "Active",
                statusColor: Colors.blue,
              ),
              _buildRecordCard(
                icon: Icons.vaccines,
                iconColor: Colors.teal,
                title: "Vaccination Record",
                date: "01/12/2024",
                description: "Annual flu vaccine administered",
                status: "Completed",
                statusColor: Colors.green,
              ),
              _buildRecordCard(
                icon: Icons.local_hospital,
                iconColor: Colors.indigo,
                title: "Surgery Report",
                date: "15/11/2024",
                description: "Minor surgical procedure - appendectomy",
                status: "Completed",
                statusColor: Colors.green,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecordCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String date,
    required String description,
    required String status,
    required Color statusColor,
  }) {
    return Builder(
      builder: (BuildContext context) {
        return GestureDetector(
          onTap: () {
            _showRecordDetails(
              context: context,
              title: title,
              date: date,
              description: description,
              status: status,
              statusColor: statusColor,
            );
          },
          child: Container(
            margin: EdgeInsets.only(bottom: 15),
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: iconColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(icon, color: iconColor, size: 24),
                    ),
                    SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey.shade800,
                            ),
                          ),
                          SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(Icons.calendar_today, size: 14, color: Colors.grey),
                              SizedBox(width: 5),
                              Text(
                                date,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        status,
                        style: TextStyle(
                          color: statusColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                  ),
                ),
                SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: () => _downloadReport(context, title),
                  icon: Icon(Icons.download, size: 18),
                  label: Text("Download Report"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade700,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showRecordDetails({
    required BuildContext context,
    required String title,
    required String date,
    required String description,
    required String status,
    required Color statusColor,
  }) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.medical_services, color: Colors.blue.shade700),
            SizedBox(width: 10),
            Expanded(child: Text(title)),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDetailRow("Date:", date),
              SizedBox(height: 10),
              _buildDetailRow("Status:", status),
              SizedBox(height: 10),
              Text(
                "Description:",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: 5),
              Text(description),
              SizedBox(height: 15),
              Text(
                "Additional Details:",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: 5),
              Text("• Test performed at Main Hospital Lab"),
              Text("• Reviewed by Dr. Sarah Johnson"),
              Text("• Results within normal range"),
              Text("• No follow-up required at this time"),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Close"),
          ),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pop(context);
              _downloadReport(context, title);
            },
            icon: Icon(Icons.download, size: 18),
            label: Text("Download"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue.shade700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: TextStyle(fontSize: 16),
          ),
        ),
      ],
    );
  }

  void _downloadReport(BuildContext context, String reportName) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.file_download, color: Colors.blue.shade700),
            SizedBox(width: 10),
            Text("Download Report"),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.picture_as_pdf,
              size: 60,
              color: Colors.red,
            ),
            SizedBox(height: 20),
            Text(
              reportName,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10),
            Text(
              "This report will be saved to your device.",
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text("Cancel"),
          ),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pop(dialogContext);
              
              // Show downloading progress
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (progressContext) => AlertDialog(
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 20),
                      Text("Downloading $reportName..."),
                    ],
                  ),
                ),
              );
              
              // Simulate download delay
              Future.delayed(Duration(seconds: 2), () {
                Navigator.pop(context); // Close progress dialog
                
                // Show success and open preview
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.white),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text("$reportName downloaded!"),
                        ),
                      ],
                    ),
                    backgroundColor: Colors.green,
                    duration: Duration(seconds: 2),
                  ),
                );
                
                // Show preview dialog
                Future.delayed(Duration(milliseconds: 500), () {
                  _showReportPreview(context, reportName);
                });
              });
            },
            icon: Icon(Icons.download, size: 18),
            label: Text("Download"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue.shade700,
            ),
          ),
        ],
      ),
    );
  }

  void _showReportPreview(BuildContext context, String reportName) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.9,
          height: MediaQuery.of(context).size.height * 0.8,
          child: Column(
            children: [
              // Header
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade700,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(4),
                    topRight: Radius.circular(4),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.picture_as_pdf, color: Colors.white),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        reportName,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              
              // Document Preview
              Expanded(
                child: Container(
                  color: Colors.grey.shade200,
                  padding: EdgeInsets.all(20),
                  child: SingleChildScrollView(
                    child: Container(
                      padding: EdgeInsets.all(30),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 10,
                            offset: Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Hospital Header
                          Center(
                            child: Column(
                              children: [
                                Icon(
                                  Icons.local_hospital,
                                  size: 50,
                                  color: Colors.blue.shade700,
                                ),
                                SizedBox(height: 10),
                                Text(
                                  "MAIN HOSPITAL",
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue.shade700,
                                  ),
                                ),
                                Text(
                                  "Medical Laboratory Department",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                                SizedBox(height: 20),
                                Divider(thickness: 2),
                              ],
                            ),
                          ),
                          
                          SizedBox(height: 20),
                          
                          // Report Title
                          Center(
                            child: Text(
                              reportName.toUpperCase(),
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                          
                          SizedBox(height: 30),
                          
                          // Patient Info
                          _buildReportRow("Patient Name:", userName),
                          _buildReportRow("Patient Email:", userEmail),
                          _buildReportRow("Date of Test:", "15/12/2024"),
                          _buildReportRow("Report ID:", "RPT-2024-001"),
                          
                          SizedBox(height: 30),
                          Divider(),
                          SizedBox(height: 20),
                          
                          // Test Results
                          Text(
                            "TEST RESULTS",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 15),
                          
                          _buildTestResult("Hemoglobin", "14.5 g/dL", "13-17 g/dL", "Normal"),
                          _buildTestResult("White Blood Cells", "7,200/μL", "4,000-11,000/μL", "Normal"),
                          _buildTestResult("Platelets", "250,000/μL", "150,000-450,000/μL", "Normal"),
                          _buildTestResult("Blood Sugar (Fasting)", "95 mg/dL", "70-100 mg/dL", "Normal"),
                          
                          SizedBox(height: 30),
                          Divider(),
                          SizedBox(height: 20),
                          
                          // Doctor's Note
                          Text(
                            "DOCTOR'S NOTES",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "All test results are within normal range. No immediate medical attention required. Continue maintaining a healthy lifestyle. Follow-up visit recommended in 6 months.",
                            style: TextStyle(fontSize: 14, height: 1.5),
                          ),
                          
                          SizedBox(height: 40),
                          
                          // Signature
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("_____________________"),
                                  SizedBox(height: 5),
                                  Text(
                                    "Dr. Sarah Johnson",
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    "Chief Laboratory Officer",
                                    style: TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text("Date: 15/12/2024"),
                                  SizedBox(height: 5),
                                  Container(
                                    padding: EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.blue.shade700, width: 2),
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: Text(
                                      "VERIFIED",
                                      style: TextStyle(
                                        color: Colors.blue.shade700,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              
              // Footer Actions
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 5,
                      offset: Offset(0, -2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context); // Close preview
                        _showPrintDialog(context, reportName);
                      },
                      icon: Icon(Icons.print),
                      label: Text("Print"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade700,
                        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context); // Close preview
                        _showShareDialog(context, reportName);
                      },
                      icon: Icon(Icons.share),
                      label: Text("Share"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade700,
                        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReportRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 150,
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTestResult(String test, String result, String range, String status) {
    Color statusColor = status == "Normal" ? Colors.green : Colors.orange;
    
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                test,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Text("Result: ", style: TextStyle(color: Colors.grey.shade600)),
              Text(result, style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          Row(
            children: [
              Text("Normal Range: ", style: TextStyle(color: Colors.grey.shade600)),
              Text(range),
            ],
          ),
        ],
      ),
    );
  }

  void _showPrintDialog(BuildContext context, String reportName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.print, color: Colors.blue.shade700),
            SizedBox(width: 10),
            Text("Print Document"),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Document: $reportName",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text("Select printer:"),
            SizedBox(height: 10),
            ListTile(
              leading: Icon(Icons.print, color: Colors.blue.shade700),
              title: Text("HP LaserJet Pro"),
              subtitle: Text("Ready"),
              trailing: Radio(
                value: true,
                groupValue: true,
                onChanged: (value) {},
              ),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.print, color: Colors.grey),
              title: Text("Canon Printer"),
              subtitle: Text("Offline"),
              trailing: Radio(
                value: false,
                groupValue: true,
                onChanged: null,
              ),
            ),
            SizedBox(height: 10),
            Text("Copies:", style: TextStyle(fontWeight: FontWeight.bold)),
            Row(
              children: [
                IconButton(
                  icon: Icon(Icons.remove_circle_outline),
                  onPressed: () {},
                ),
                Text("1", style: TextStyle(fontSize: 18)),
                IconButton(
                  icon: Icon(Icons.add_circle_outline),
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pop(context);
              _startPrinting(context, reportName);
            },
            icon: Icon(Icons.print, size: 18),
            label: Text("Print"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue.shade700,
            ),
          ),
        ],
      ),
    );
  }

  void _startPrinting(BuildContext context, String reportName) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 20),
            Text("Preparing document for printing..."),
            SizedBox(height: 10),
            Text(
              "Please wait",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );

    Future.delayed(Duration(seconds: 2), () {
      Navigator.pop(context); // Close progress
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green),
              SizedBox(width: 10),
              Text("Print Job Sent"),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.print, size: 60, color: Colors.blue.shade700),
              SizedBox(height: 20),
              Text(
                "$reportName has been sent to the printer.",
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 10),
              Text(
                "Printer: HP LaserJet Pro",
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("OK"),
            ),
          ],
        ),
      );
    });
  }

  void _showShareDialog(BuildContext context, String reportName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.share, color: Colors.blue.shade700),
            SizedBox(width: 10),
            Text("Share Document"),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Share $reportName via:",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            ListTile(
              leading: Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.email, color: Colors.blue.shade700),
              ),
              title: Text("Email"),
              subtitle: Text("Send via email"),
              onTap: () {
                Navigator.pop(context);
                _shareViaEmail(context, reportName);
              },
            ),
            ListTile(
              leading: Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.message, color: Colors.green.shade700),
              ),
              title: Text("WhatsApp"),
              subtitle: Text("Share on WhatsApp"),
              onTap: () {
                Navigator.pop(context);
                _shareViaWhatsApp(context, reportName);
              },
            ),
            ListTile(
              leading: Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.link, color: Colors.orange.shade700),
              ),
              title: Text("Copy Link"),
              subtitle: Text("Copy shareable link"),
              onTap: () {
                Navigator.pop(context);
                _copyLink(context, reportName);
              },
            ),
            ListTile(
              leading: Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.purple.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.more_horiz, color: Colors.purple.shade700),
              ),
              title: Text("More Options"),
              subtitle: Text("Other sharing options"),
              onTap: () {
                Navigator.pop(context);
                _showMoreShareOptions(context, reportName);
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
        ],
      ),
    );
  }

  void _shareViaEmail(BuildContext context, String reportName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.email, color: Colors.blue.shade700),
            SizedBox(width: 10),
            Text("Send via Email"),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: "Recipient Email",
                hintText: "doctor@hospital.com",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            SizedBox(height: 15),
            TextField(
              decoration: InputDecoration(
                labelText: "Subject",
                hintText: "Medical Report",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.subject),
              ),
            ),
            SizedBox(height: 15),
            TextField(
              maxLines: 3,
              decoration: InputDecoration(
                labelText: "Message (Optional)",
                hintText: "Add a message...",
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Row(
                    children: [
                      Icon(Icons.check_circle, color: Colors.white),
                      SizedBox(width: 10),
                      Text("Email sent successfully!"),
                    ],
                  ),
                  backgroundColor: Colors.green,
                ),
              );
            },
            icon: Icon(Icons.send, size: 18),
            label: Text("Send"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue.shade700,
            ),
          ),
        ],
      ),
    );
  }

  void _shareViaWhatsApp(BuildContext context, String reportName) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 20),
            Text("Opening WhatsApp..."),
          ],
        ),
      ),
    );

    Future.delayed(Duration(seconds: 1), () {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.check_circle, color: Colors.white),
              SizedBox(width: 10),
              Expanded(child: Text("$reportName ready to share on WhatsApp")),
            ],
          ),
          backgroundColor: Colors.green,
        ),
      );
    });
  }

  void _copyLink(BuildContext context, String reportName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.link, color: Colors.white),
            SizedBox(width: 10),
            Expanded(
              child: Text("Link copied to clipboard!"),
            ),
          ],
        ),
        backgroundColor: Colors.orange.shade700,
        action: SnackBarAction(
          label: "VIEW",
          textColor: Colors.white,
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: Text("Shareable Link"),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Share this link with others:"),
                    SizedBox(height: 10),
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Text(
                        "https://hospital.com/reports/${reportName.replaceAll(' ', '-').toLowerCase()}",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.blue.shade700,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Valid for 7 days",
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text("Close"),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void _showMoreShareOptions(BuildContext context, String reportName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("More Share Options"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.cloud_upload, color: Colors.blue),
              title: Text("Upload to Cloud"),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Uploading to cloud...")),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.bluetooth, color: Colors.blue),
              title: Text("Send via Bluetooth"),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Searching for devices...")),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.qr_code, color: Colors.blue),
              title: Text("Generate QR Code"),
              onTap: () {
                Navigator.pop(context);
                _showQRCode(context, reportName);
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Close"),
          ),
        ],
      ),
    );
  }

  void _showQRCode(BuildContext context, String reportName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("QR Code"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.qr_code,
                size: 150,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 15),
            Text(
              "Scan to access $reportName",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Close"),
          ),
        ],
      ),
    );
  }

  void _showThemeDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.palette, color: Colors.blue.shade700),
            SizedBox(width: 10),
            Text('Theme Selection'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.light_mode, color: Colors.orange),
              title: Text('Light Theme'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Light theme selected')),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.dark_mode, color: Colors.indigo),
              title: Text('Dark Theme'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Dark theme coming soon!')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showProfileDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.person, color: Colors.blue.shade700),
            SizedBox(width: 10),
            Text('Profile'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.blue.shade100,
                child: Text(
                  userName.isNotEmpty ? userName[0].toUpperCase() : 'U',
                  style: TextStyle(
                    color: Colors.blue.shade700,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(userName),
              subtitle: Text(userEmail),
            ),
            Divider(),
            Text('Profile page coming soon!'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }
}
