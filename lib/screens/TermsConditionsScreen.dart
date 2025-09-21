import 'package:flutter/material.dart';

class TermsConditionsScreen extends StatefulWidget {
  @override
  _TermsConditionsScreenState createState() => _TermsConditionsScreenState();
}

class _TermsConditionsScreenState extends State<TermsConditionsScreen> {
  bool termsAccepted = true;
  bool privacyAccepted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: Color(0xFF005BAC),
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Row(
                children: [
                  Icon(Icons.arrow_back, color: Colors.white),
                  SizedBox(width: 10),
                  Text(
                    'Terms & Conditions',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(16),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.article_outlined,
                            size: 30,
                            color: Colors.grey,
                          ),
                          SizedBox(width: 8),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Terms of Service',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                'Last Updated: April 11, 2025',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      _buildSection(
                        '1. Introduction',
                        'Welcome to My Council. These Terms and Conditions govern your use of the My Council mobile application provided by SLT.',
                      ),
                      _buildSection(
                        '2. Services',
                        'My Council provides various community messaging and notification services including but not limited to waste collection notifications.',
                      ),
                      _buildSection(
                        '3. Privacy Policy',
                        'Your use of the app is also governed by our Privacy Policy which can be found in the app settings or on our website.',
                      ),
                      _buildSection(
                        '4. Location Data',
                        'The app collects and processes location data to provide you with relevant notifications about municipal services in your area.',
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: [
                  CheckboxListTile(
                    value: termsAccepted,
                    onChanged: (val) {
                      setState(() {
                        termsAccepted = val!;
                      });
                    },
                    title: Text("I accept the Terms & Conditions"),
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                  CheckboxListTile(
                    value: privacyAccepted,
                    onChanged: (val) {
                      setState(() {
                        privacyAccepted = val!;
                      });
                    },
                    title: Text("I agree to the Privacy Policy"),
                    controlAffinity: ListTileControlAffinity.leading,
                  ),

                  // In the TermsConditionsScreen's build method, modify the Continue button:
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF005BAC),
                        foregroundColor: Color.fromARGB(255, 249, 249, 250),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed:
                          termsAccepted && privacyAccepted
                              ? () {
                                // Complete registration and navigate to home
                                Navigator.pushReplacementNamed(
                                  context,
                                  '/home',
                                );
                              }
                              : null,
                      child: Text("Continue", style: TextStyle(fontSize: 16)),
                    ),
                  ),
                  SizedBox(height: 10),
                  SizedBox(height: 10),
                  Text(
                    "Powered by Sri Lanka Telecom",
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 4),
          Text(content, style: TextStyle(fontSize: 14, color: Colors.black87)),
        ],
      ),
    );
  }
}
