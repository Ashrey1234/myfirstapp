import 'package:flutter/material.dart';
import '../patient/patient_home.dart';

class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  String selectedRole = "Patient";
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isTablet = screenWidth > 600;
    final maxWidth = isTablet ? 500.0 : double.infinity;

    return Scaffold(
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
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.06,
                vertical: screenHeight * 0.02,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxWidth),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Hospital Icon/Logo
                    Container(
                      padding: EdgeInsets.all(isTablet ? 25 : 20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 10,
                            offset: Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.local_hospital,
                        size: isTablet ? 100 : 80,
                        color: Colors.blue.shade700,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.03),

                    Text(
                      "Hospital Booking",
                      style: TextStyle(
                        fontSize: isTablet ? 38 : 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            color: Colors.black26,
                            offset: Offset(2, 2),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Create your account",
                      style: TextStyle(
                        fontSize: isTablet ? 18 : 16,
                        color: Colors.white70,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.04),

                    // Full Name Field
                    _buildTextField(
                      controller: nameController,
                      labelText: "Full Name",
                      icon: Icons.person,
                      isTablet: isTablet,
                    ),
                    SizedBox(height: screenHeight * 0.02),

                    // Email Field
                    _buildTextField(
                      controller: emailController,
                      labelText: "Email",
                      icon: Icons.email,
                      isTablet: isTablet,
                    ),
                    SizedBox(height: screenHeight * 0.02),

                    // Phone Number Field
                    _buildTextField(
                      labelText: "Phone Number",
                      icon: Icons.phone,
                      isTablet: isTablet,
                    ),
                    SizedBox(height: screenHeight * 0.02),

                    // Role Selection
                    Container(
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
                        value: selectedRole,
                        decoration: InputDecoration(
                          labelText: "Register as",
                          labelStyle: TextStyle(fontSize: isTablet ? 18 : 16),
                          prefixIcon: Icon(
                            Icons.person_outline,
                            color: Colors.blue.shade700,
                            size: isTablet ? 28 : 24,
                          ),
                          border: InputBorder.none,
                        ),
                        style: TextStyle(
                          fontSize: isTablet ? 18 : 16,
                          color: Colors.black87,
                        ),
                        items: ["Patient", "Doctor"].map((String role) {
                          return DropdownMenuItem<String>(
                            value: role,
                            child: Text(role),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          setState(() {
                            selectedRole = newValue!;
                          });
                        },
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.02),

                    // Password Field
                    _buildTextField(
                      controller: passwordController,
                      labelText: "Password",
                      icon: Icons.lock,
                      isTablet: isTablet,
                      obscureText: _obscurePassword,
                      isPassword: true,
                      onToggleVisibility: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                    SizedBox(height: screenHeight * 0.02),

                    // Confirm Password Field
                    _buildTextField(
                      controller: confirmPasswordController,
                      labelText: "Confirm Password",
                      icon: Icons.lock_outline,
                      isTablet: isTablet,
                      obscureText: _obscureConfirmPassword,
                      isPassword: true,
                      onToggleVisibility: () {
                        setState(() {
                          _obscureConfirmPassword = !_obscureConfirmPassword;
                        });
                      },
                    ),
                    SizedBox(height: screenHeight * 0.03),

                    // Register Button
                    SizedBox(
                      width: double.infinity,
                      height: isTablet ? 60 : 55,
                      child: ElevatedButton(
                        onPressed: () {
                          // Validate fields
                          String name = nameController.text.trim();
                          String email = emailController.text.trim();
                          
                          if (name.isEmpty || email.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Please fill in all required fields'),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }
                          
                          // Show success message
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Registration successful! Please login.'),
                              backgroundColor: Colors.green,
                              duration: Duration(seconds: 2),
                            ),
                          );
                          
                          // Navigate to login screen after 2 seconds
                          Future.delayed(Duration(seconds: 2), () {
                            Navigator.pop(context);
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue.shade700,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 5,
                        ),
                        child: Text(
                          "Register",
                          style: TextStyle(
                            fontSize: isTablet ? 20 : 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.02),

                    // Login Link
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child: TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: RichText(
                          text: TextSpan(
                            text: "Already have an account? ",
                            style: TextStyle(
                              color: Colors.grey.shade700,
                              fontSize: isTablet ? 16 : 14,
                            ),
                            children: [
                              TextSpan(
                                text: "Login",
                                style: TextStyle(
                                  color: Colors.blue.shade700,
                                  fontWeight: FontWeight.bold,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    TextEditingController? controller,
    required String labelText,
    required IconData icon,
    required bool isTablet,
    bool obscureText = false,
    bool isPassword = false,
    VoidCallback? onToggleVisibility,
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
        obscureText: obscureText,
        style: TextStyle(fontSize: isTablet ? 18 : 16),
        decoration: InputDecoration(
          labelText: labelText,
          labelStyle: TextStyle(fontSize: isTablet ? 18 : 16),
          prefixIcon: Icon(
            icon,
            color: Colors.blue.shade700,
            size: isTablet ? 28 : 24,
          ),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    obscureText ? Icons.visibility_off : Icons.visibility,
                    color: Colors.blue.shade700,
                    size: isTablet ? 28 : 24,
                  ),
                  onPressed: onToggleVisibility,
                )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.symmetric(
            vertical: isTablet ? 20 : 16,
            horizontal: 16,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
}
