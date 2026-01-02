import 'package:flutter/material.dart';
import 'patient_home.dart';
import 'book_appointment.dart';
import 'my_appointments.dart';
import 'notifications.dart';
import 'medical_records.dart';

class SharedPatientDrawer extends StatelessWidget {
  final String userName;
  final String userEmail;
  final String currentPage;

  const SharedPatientDrawer({
    Key? key,
    required this.userName,
    required this.userEmail,
    required this.currentPage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.blue.shade700,
              Colors.teal.shade400,
            ],
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  UserAccountsDrawerHeader(
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                    ),
                    currentAccountPicture: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Text(
                        userName.isNotEmpty ? userName[0].toUpperCase() : 'U',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade700,
                        ),
                      ),
                    ),
                    accountName: Text(
                      userName,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    accountEmail: Text(
                      userEmail,
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.home,
                    title: "Home",
                    isSelected: currentPage == "home",
                    onTap: () {
                      if (currentPage != "home") {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PatientHomePage(
                              userName: userName,
                              userEmail: userEmail,
                            ),
                          ),
                        );
                      } else {
                        Navigator.pop(context);
                      }
                    },
                  ),
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.calendar_today,
                    title: "Book Appointment",
                    isSelected: currentPage == "book_appointment",
                    onTap: () {
                      if (currentPage != "book_appointment") {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BookAppointmentPage(
                              userName: userName,
                              userEmail: userEmail,
                            ),
                          ),
                        );
                      } else {
                        Navigator.pop(context);
                      }
                    },
                  ),
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.list_alt,
                    title: "My Appointments",
                    isSelected: currentPage == "my_appointments",
                    onTap: () {
                      if (currentPage != "my_appointments") {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MyAppointmentsPage(
                              userName: userName,
                              userEmail: userEmail,
                            ),
                          ),
                        );
                      } else {
                        Navigator.pop(context);
                      }
                    },
                  ),
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.medical_services,
                    title: "Medical Records",
                    isSelected: currentPage == "medical_records",
                    onTap: () {
                      if (currentPage != "medical_records") {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MedicalRecordsPage(
                              userName: userName,
                              userEmail: userEmail,
                            ),
                          ),
                        );
                      } else {
                        Navigator.pop(context);
                      }
                    },
                  ),
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.notifications,
                    title: "Notifications",
                    isSelected: currentPage == "notifications",
                    onTap: () {
                      if (currentPage != "notifications") {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => NotificationsPage(
                              userName: userName,
                              userEmail: userEmail,
                            ),
                          ),
                        );
                      } else {
                        Navigator.pop(context);
                      }
                    },
                  ),
                  Divider(color: Colors.white54, thickness: 1, height: 30),
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.palette,
                    title: "Theme Selection",
                    isSelected: false,
                    onTap: () {
                      Navigator.pop(context);
                      _showThemeDialog(context);
                    },
                  ),
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.person,
                    title: "Profile",
                    isSelected: false,
                    onTap: () {
                      Navigator.pop(context);
                      _showProfileDialog(context);
                    },
                  ),
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.settings,
                    title: "Settings",
                    isSelected: false,
                    onTap: () {
                      Navigator.pop(context);
                      _showSettingsDialog(context);
                    },
                  ),
                ],
              ),
            ),
            Divider(color: Colors.white54, thickness: 1, height: 1),
            _buildDrawerItem(
              context: context,
              icon: Icons.logout,
              title: "Logout",
              isSelected: false,
              onTap: () {
                _showLogoutDialog(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(
        title,
        style: TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
        ),
      ),
      selected: isSelected,
      selectedTileColor: Colors.white.withOpacity(0.2),
      onTap: onTap,
      hoverColor: Colors.white24,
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
            Text('My Profile'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 40,
                backgroundColor: Colors.blue.shade100,
                child: Text(
                  userName.isNotEmpty ? userName[0].toUpperCase() : 'U',
                  style: TextStyle(
                    fontSize: 40,
                    color: Colors.blue.shade700,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            _buildProfileRow(Icons.person, "Name", userName),
            _buildProfileRow(Icons.email, "Email", userEmail),
            _buildProfileRow(Icons.phone, "Phone", "+255 123 456 789"),
            _buildProfileRow(Icons.cake, "Date of Birth", "01/01/1990"),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Edit profile coming soon!')),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue.shade700,
            ),
            child: Text('Edit Profile'),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileRow(IconData icon, String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showSettingsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.settings, color: Colors.blue.shade700),
            SizedBox(width: 10),
            Text('Settings'),
          ],
        ),
        content: Text('Settings page coming soon!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.logout, color: Colors.red),
            SizedBox(width: 10),
            Text('Logout'),
          ],
        ),
        content: Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: Text('Logout'),
          ),
        ],
      ),
    );
  }
}
