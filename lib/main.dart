import 'package:flutter/material.dart';
import 'package:garbage_application/screens/ForgotPasswordScreen.dart';
import 'package:garbage_application/screens/GarbageCollectionMapScreen.dart';
import 'package:garbage_application/screens/ReportHistoryScreen.dart';
import 'package:garbage_application/screens/ReportIssueScreen.dart';
import 'package:garbage_application/screens/ServiceAnnouncementsScreen.dart';
import 'package:garbage_application/screens/TermsConditionsScreen.dart';
import 'package:garbage_application/screens/events_screen.dart';
import 'package:garbage_application/screens/home_screen.dart';
import 'package:garbage_application/screens/notifications_screen.dart';
import 'package:garbage_application/screens/profile_screen.dart';
import 'screens/welcome_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';


void main() {
  runApp(MyCouncilApp());
}

class MyCouncilApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Council',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => WelcomeScreen(),
        '/login': (context) => LoginScreen(),
        '/home': (context) => HomeScreen(),
        '/register': (context) => RegisterScreen(),
        '/notifications': (context) => NotificationsScreen(),
        '/garbageMap': (context) => GarbageCollectionMapScreen(), // << ADD THIS
        '/events': (context) => EventsScreen(),
        '/profile': (context) => ProfileScreen(),
        '/service-announcements': (context) => ServiceAnnouncementsScreen(),
        '/report-issue': (context) => ReportIssueScreen(),
        '/report-history': (context) => ReportHistoryScreen(),
        '/forgot-password': (context) => ForgotPasswordScreen(),
         '/terms': (context) => TermsConditionsScreen(),
      },
    );
  }
}
