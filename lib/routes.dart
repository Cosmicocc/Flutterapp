import 'package:flutter/material.dart';
import 'package:bullyng_app/screens/test/test.dart';
import 'screens/auth/register_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/contacts/contacts_list_screen.dart';
import 'screens/contacts/add_contact_screen.dart';
import 'screens/profile/profile_screen.dart';

class AppRoutes {
  static const String register = '/register';
  static const String login = '/login';
  static const String contactsList = '/contacts';
  static const String addContact = '/add-contact';
  static const String profile = '/profile';
  static const String test = '/test';

  static Map<String, WidgetBuilder> get routes => {
        register: (context) => const RegisterScreen(),
        login: (context) => const LoginScreen(),
        contactsList: (context) => const ContactsListScreen(),
        addContact: (context) => const AddContactScreen(),
        profile: (context) => const ProfileScreen(),
        test: (context) => NoiseMeterApp()
      };
}
