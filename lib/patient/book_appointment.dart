import 'package:flutter/material.dart';
import 'shared_drawer.dart';

class BookAppointmentPage extends StatefulWidget {
  final String userName;
  final String userEmail;

  const BookAppointmentPage({
    Key? key,
    required this.userName,
    required this.userEmail,
  }) : super(key: key);

  @override
  _BookAppointmentPageState createState() => _BookAppointmentPageState();
}

class _BookAppointmentPageState extends State<BookAppointmentPage> {
  String? selectedDoctor;
  String? selectedSpecialty;
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  final TextEditingController reasonController = TextEditingController();

  final List<String> specialties = [
    'General Medicine',
    'Cardiology',
    'Dermatology',
    'Pediatrics',
    'Orthopedics',
    'Neurology',
    'Gynecology',
  ];

  final Map<String, List<String>> doctorsBySpecialty = {
    'General Medicine': ['Dr. John Smith', 'Dr. Sarah Johnson'],
    'Cardiology': ['Dr. Michael Brown', 'Dr. Emily Davis'],
    'Dermatology': ['Dr. David Wilson', 'Dr. Lisa Anderson'],
    'Pediatrics': ['Dr. James Taylor', 'Dr. Patricia Martinez'],
    'Orthopedics': ['Dr. Robert Garcia', 'Dr. Jennifer Rodriguez'],
    'Neurology': ['Dr. William Lee', 'Dr. Mary White'],
    'Gynecology': ['Dr. Christopher Harris', 'Dr. Barbara Clark'],
  };

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isTablet = screenWidth > 600;

    return Scaffold(
      appBar: AppBar(
        title: Text("Book Appointment"),
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      drawer: SharedPatientDrawer(
        userName: widget.userName,
        userEmail: widget.userEmail,
        currentPage: "book_appointment",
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
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header Card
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
                          color: Colors.blue.shade700,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.calendar_today,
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
                              "Schedule Appointment",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue.shade700,
                              ),
                            ),
                            Text(
                              "Fill in the details below",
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

                SizedBox(height: 30),

                // Specialty Selection
                _buildDropdownField(
                  label: "Select Specialty",
                  icon: Icons.medical_services,
                  value: selectedSpecialty,
                  items: specialties,
                  onChanged: (value) {
                    setState(() {
                      selectedSpecialty = value;
                      selectedDoctor = null; // Reset doctor selection
                    });
                  },
                ),

                SizedBox(height: 20),

                // Doctor Selection
                _buildDropdownField(
                  label: "Select Doctor",
                  icon: Icons.person,
                  value: selectedDoctor,
                  items: selectedSpecialty != null
                      ? doctorsBySpecialty[selectedSpecialty]!
                      : [],
                  onChanged: selectedSpecialty != null
                      ? (value) {
                          setState(() {
                            selectedDoctor = value;
                          });
                        }
                      : null,
                  enabled: selectedSpecialty != null,
                ),

                SizedBox(height: 20),

                // Date Selection
                _buildDateField(context),

                SizedBox(height: 20),

                // Time Selection
                _buildTimeField(context),

                SizedBox(height: 20),

                // Reason for Visit
                _buildTextField(
                  controller: reasonController,
                  label: "Reason for Visit",
                  icon: Icons.notes,
                  maxLines: 4,
                ),

                SizedBox(height: 30),

                // Book Button
                SizedBox(
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      // Check if form is valid
                      if (!_isFormValid()) {
                        // Show error message
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Please fill in all fields'),
                            backgroundColor: Colors.red,
                            duration: Duration(seconds: 2),
                          ),
                        );
                        return;
                      }
                      _bookAppointment();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _isFormValid() 
                          ? Colors.blue.shade700 
                          : Colors.grey.shade400,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 5,
                    ),
                    child: Text(
                      "Book Appointment",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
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

  Widget _buildDropdownField({
    required String label,
    required IconData icon,
    required String? value,
    required List<String> items,
    required Function(String?)? onChanged,
    bool enabled = true,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(horizontal: 15),
      child: DropdownButtonFormField<String>(
        value: value,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.blue.shade700),
          border: InputBorder.none,
        ),
        items: items.map((item) {
          return DropdownMenuItem(
            value: item,
            child: Text(item),
          );
        }).toList(),
        onChanged: enabled ? onChanged : null,
      ),
    );
  }

  Widget _buildDateField(BuildContext context) {
    return GestureDetector(
      onTap: () => _selectDate(context),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(Icons.calendar_today, color: Colors.blue.shade700),
            SizedBox(width: 15),
            Expanded(
              child: Text(
                selectedDate != null
                    ? "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}"
                    : "Select Date",
                style: TextStyle(
                  fontSize: 16,
                  color: selectedDate != null ? Colors.black87 : Colors.grey,
                ),
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeField(BuildContext context) {
    return GestureDetector(
      onTap: () => _selectTime(context),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(Icons.access_time, color: Colors.blue.shade700),
            SizedBox(width: 15),
            Expanded(
              child: Text(
                selectedTime != null
                    ? selectedTime!.format(context)
                    : "Select Time",
                style: TextStyle(
                  fontSize: 16,
                  color: selectedTime != null ? Colors.black87 : Colors.grey,
                ),
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.blue.shade700),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 90)),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: ColorScheme.light(
              primary: Colors.blue.shade700,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: ColorScheme.light(
              primary: Colors.blue.shade700,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        selectedTime = picked;
      });
    }
  }

  bool _isFormValid() {
    return selectedSpecialty != null &&
        selectedDoctor != null &&
        selectedDate != null &&
        selectedTime != null &&
        reasonController.text.trim().isNotEmpty;
  }

  void _bookAppointment() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green),
            SizedBox(width: 10),
            Text('Success!'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Appointment booked successfully!'),
            SizedBox(height: 15),
            Text('Doctor: $selectedDoctor', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('Date: ${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'),
            Text('Time: ${selectedTime!.format(context)}'),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue.shade700,
            ),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    reasonController.dispose();
    super.dispose();
  }
}
