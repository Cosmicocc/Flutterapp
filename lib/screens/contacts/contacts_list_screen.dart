import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:bullyng_app/models/fire_model.dart';
import '../../routes.dart';
import '../../widgets/bottom_navigation.dart';

class ContactsListScreen extends StatefulWidget {
  const ContactsListScreen({super.key});

  @override
  State<ContactsListScreen> createState() => _ContactsListScreenState();
}

class _ContactsListScreenState extends State<ContactsListScreen> {
  int _currentIndex = 0;
  final _searchController = TextEditingController();
  List<Contact> contacts = [];

  @override
  void initState() {
    super.initState();
    getContacts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onNavTap(int index) {
    setState(() {
      _currentIndex = index;
    });

    if (index == 0) {
      Navigator.pushNamed(context, AppRoutes.home);
    } else if (index == 1) {
      Navigator.pushNamed(
        context,
        AppRoutes.contactsList,
      ); // << Esto navega a Contactos
    } else if (index == 2) {
      Navigator.pushNamed(context, AppRoutes.profile);
    }
  }

  Future<void> getContacts() async {
    try {
      QuerySnapshot snapshot =
          await FirebaseFirestore.instance.collection("contacts").get();

      final List<Contact> loadedContacts =
          snapshot.docs.map((doc) {
            return Contact.fromMap(doc.data() as Map<String, dynamic>);
          }).toList();

      setState(() {
        contacts = loadedContacts;
      });
    } catch (e) {
      print('Error al obtener contactos: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Contactos'),
        actions: [
          // Añadimos un botón para acceder a la pantalla de selección de iconos
          IconButton(
            icon: const Icon(Icons.palette),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.iconSelector);
            },
            tooltip: 'Modificar Iconos',
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Buscar contactos',
                  hintStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
                  prefixIcon: const Icon(Icons.search, color: Colors.white54),
                  filled: true,
                  fillColor: const Color(0xFF1E1E1E),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                ),
                style: const TextStyle(color: Colors.white),
              ),
            ),
            Expanded(
              child:
                  contacts.isEmpty
                      ? const Center(
                        child: Text(
                          'No hay contactos',
                          style: TextStyle(color: Colors.white70),
                        ),
                      )
                      : ListView.builder(
                        padding: const EdgeInsets.all(8),
                        itemCount: contacts.length,
                        itemBuilder: (context, index) {
                          final contact = contacts[index];
                          return Card(
                            color: const Color(0xFF1E1E1E),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: Theme.of(context).primaryColor,
                                child: Text(
                                  contact.name.isNotEmpty
                                      ? contact.name[0].toUpperCase()
                                      : '?',
                                  style: const TextStyle(color: Colors.white),
                                ),
                              ),
                              title: Text(
                                contact.name,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                ),
                              ),
                              subtitle: Text(
                                contact.phone,
                                style: const TextStyle(color: Colors.white70),
                              ),
                              trailing: IconButton(
                                icon: const Icon(
                                  Icons.phone,
                                  color: Colors.white60,
                                ),
                                onPressed: () {
                                  // Aquí podrías hacer algo como llamar al contacto o abrir una acción
                                },
                              ),
                              onTap: () {
                                // Detalles del contacto (si agregas una pantalla futura)
                              },
                            ),
                          );
                        },
                      ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.pushNamed(context, AppRoutes.addContact);
          await getContacts(); // Recarga al volver
        },
        backgroundColor: Theme.of(context).primaryColor,
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: BottomNavigation(
        currentIndex: _currentIndex,
        onTap: _onNavTap,
      ),
    );
  }
}
