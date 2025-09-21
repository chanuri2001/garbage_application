import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatefulWidget {
  @override
  _ForgotPasswordScreenState createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  String _recoveryMethod = 'email';
  final TextEditingController _contactController = TextEditingController();
  bool _isLoading = false;
  final Color primaryBlue = const Color.fromARGB(255, 17, 47, 94); // Standard blue color

  @override
  void dispose() {
    _contactController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with icon
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: primaryBlue.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.lock_reset, color: primaryBlue),
                  ),
                  SizedBox(width: 16),
                  Text(
                    'Forgot Password',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),

              // Recovery Instructions
              Text(
                'Recover your account',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Enter your registered email or phone number to receive password reset instructions',
                style: TextStyle(color: Colors.grey[600], height: 1.5),
              ),
              SizedBox(height: 30),

              // Email/Phone Input
              TextField(
                controller: _contactController,
                decoration: InputDecoration(
                  labelText: 'Email or Phone Number',
                  hintText: 'Enter your email or phone number',
                  prefixIcon: Icon(Icons.email_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: primaryBlue, width: 2),
                  ),
                  contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 24),

              // Recovery Method
              Text(
                'Select recovery method:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade200),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    _buildMethodTile(
                      icon: Icons.email_outlined,
                      title: 'Email',
                      subtitle: 'Send reset link to your email',
                      value: 'email',
                    ),
                    Divider(height: 0, thickness: 1, indent: 16, endIndent: 16),
                    _buildMethodTile(
                      icon: Icons.sms_outlined,
                      title: 'SMS',
                      subtitle: 'Send OTP to your phone',
                      value: 'sms',
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),

              // Submit Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _sendResetLink,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBlue,
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 0,
                  ),
                  child: _isLoading
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          'Continue',
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                ),
              ),
              SizedBox(height: 24),

              // Login Link
              Center(
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: RichText(
                    text: TextSpan(
                      style: TextStyle(color: Colors.grey[600]),
                      children: [
                        TextSpan(text: 'Remember your password? '),
                        TextSpan(
                          text: 'Log In',
                          style: TextStyle(
                            color: primaryBlue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Footer
              SizedBox(height: 40),
              Center(
                child: Column(
                  children: [
                    Text('Powered by', style: TextStyle(fontSize: 12, color: Colors.grey)),
                    SizedBox(height: 8),
                    Text(
                      'Sri Lanka Telecom',
                      style: TextStyle(
                        color: primaryBlue,
                        fontWeight: FontWeight.bold,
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

  Widget _buildMethodTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required String value,
  }) {
    return ListTile(
      leading: Icon(icon, color: primaryBlue),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey)),
      trailing: Radio<String>(
        value: value,
        groupValue: _recoveryMethod,
        onChanged: (String? value) {
          setState(() {
            _recoveryMethod = value!;
          });
        },
        activeColor: primaryBlue,
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      onTap: () {
        setState(() {
          _recoveryMethod = value;
        });
      },
    );
  }

  Future<void> _sendResetLink() async {
    if (_contactController.text.isEmpty) {
      _showErrorDialog('Please enter your email or phone number');
      return;
    }

    if (_recoveryMethod == 'email' && !_isValidEmail(_contactController.text)) {
      _showErrorDialog('Please enter a valid email address');
      return;
    }

    if (_recoveryMethod == 'sms' && !_isValidPhone(_contactController.text)) {
      _showErrorDialog('Please enter a valid phone number');
      return;
    }

    setState(() => _isLoading = true);
    await Future.delayed(Duration(seconds: 2));
    setState(() => _isLoading = false);
    _showSuccessDialog();
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  bool _isValidPhone(String phone) {
    return RegExp(r'^[0-9]{10}$').hasMatch(phone);
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Error', style: TextStyle(color: Colors.red)),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK', style: TextStyle(color: primaryBlue)),
          ),
        ],
      ),
    );
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Success!', style: TextStyle(color: Colors.green)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_recoveryMethod == 'email'
                ? 'Password reset link has been sent to your email.'
                : 'OTP has been sent to your phone number.'),
            SizedBox(height: 16),
            Text(
              'Please check your ${_recoveryMethod == 'email' ? 'email inbox' : 'SMS messages'} to reset your password.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK', style: TextStyle(color: primaryBlue)),
          ),
        ],
      ),
    );
  }
}