import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dynamic_icon/flutter_dynamic_icon.dart';

class IconSelectorScreen extends StatefulWidget {
  const IconSelectorScreen({Key? key}) : super(key: key);

  @override
  State<IconSelectorScreen> createState() => _IconSelectorScreenState();
}

class _IconSelectorScreenState extends State<IconSelectorScreen> {
  final TextEditingController _searchController = TextEditingController();
  String? _selectedIcon;
  bool _isChangingIcon = false;

  // Lista de iconos disponibles con sus nombres y rutas de assets
  final List<Map<String, dynamic>> _icons = [
    {
      'name': 'Default',
      'asset': 'assets/app_icons/default.png',
      'iconName': 'default',
    },
    {'name': 'Dark', 'asset': 'assets/app_icons/dark.png', 'iconName': 'dark'},
    {
      'name': 'Light',
      'asset': 'assets/app_icons/light.png',
      'iconName': 'light',
    },
    {'name': 'Blue', 'asset': 'assets/app_icons/blue.png', 'iconName': 'blue'},
    {'name': 'Red', 'asset': 'assets/app_icons/red.png', 'iconName': 'red'},
    {
      'name': 'Green',
      'asset': 'assets/app_icons/green.png',
      'iconName': 'green',
    },
    {
      'name': 'Yellow',
      'asset': 'assets/app_icons/yellow.png',
      'iconName': 'yellow',
    },
    {
      'name': 'Purple',
      'asset': 'assets/app_icons/purple.png',
      'iconName': 'purple',
    },
    {
      'name': 'Orange',
      'asset': 'assets/app_icons/orange.png',
      'iconName': 'orange',
    },
    {'name': 'Pink', 'asset': 'assets/app_icons/pink.png', 'iconName': 'pink'},
    {'name': 'Teal', 'asset': 'assets/app_icons/teal.png', 'iconName': 'teal'},
    {'name': 'Cyan', 'asset': 'assets/app_icons/cyan.png', 'iconName': 'cyan'},
  ];

  List<Map<String, dynamic>> _filteredIcons = [];

  @override
  void initState() {
    super.initState();
    _filteredIcons = List.from(_icons);
    _searchController.addListener(_filterIcons);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterIcons() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredIcons = List.from(_icons);
      } else {
        _filteredIcons =
            _icons
                .where((icon) => icon['name'].toLowerCase().contains(query))
                .toList();
      }
    });
  }

  Future<void> _changeAppIcon(String? iconName) async {
    setState(() {
      _isChangingIcon = true;
    });

    try {
      if (iconName == 'default') {
        // Usar null en lugar de resetLauncherIcon
        await FlutterDynamicIcon.setAlternateIconName(null);
      } else {
        await FlutterDynamicIcon.setAlternateIconName(iconName);
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Icono de la aplicación cambiado a ${iconName ?? "default"}',
            ),
          ),
        );
      }
    } on PlatformException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al cambiar el icono: ${e.message}')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isChangingIcon = false;
        });
      }
    }
  }

  void confirmIconChange() async {
    if (_selectedIcon != null) {
      Navigator.pop(context);
      await _changeAppIcon(_selectedIcon);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor selecciona un icono primero')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          'Modificar Iconos',
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.check, color: Colors.white),
            onPressed: confirmIconChange,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Buscar icono',
                hintStyle: const TextStyle(color: Colors.white70),
                prefixIcon: const Icon(Icons.search, color: Colors.purple),
                filled: true,
                fillColor: Colors.purple.withOpacity(0.2),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
              style: const TextStyle(color: Colors.white),
            ),
          ),
          Expanded(
            child:
                _isChangingIcon
                    ? const Center(
                      child: CircularProgressIndicator(color: Colors.purple),
                    )
                    : GridView.builder(
                      padding: const EdgeInsets.all(16),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            childAspectRatio: 1,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                          ),
                      itemCount: _filteredIcons.length,
                      itemBuilder: (context, index) {
                        final icon = _filteredIcons[index];
                        final isSelected = _selectedIcon == icon['iconName'];

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedIcon = icon['iconName'];
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color:
                                    isSelected
                                        ? Colors.purple
                                        : Colors.transparent,
                                width: 2,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Icon(
                                    _getIconData(index),
                                    color: _getIconColor(index),
                                    size: 30,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  icon['name'],
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
          ),
        ],
      ),
    );
  }

  IconData _getIconData(int index) {
    // Asignar diferentes iconos según el índice
    final iconsList = [
      Icons.home,
      Icons.dark_mode,
      Icons.light_mode,
      Icons.water,
      Icons.favorite,
      Icons.eco,
      Icons.wb_sunny,
      Icons.palette,
      Icons.local_fire_department,
      Icons.cake,
      Icons.beach_access,
      Icons.ac_unit,
    ];

    return index < iconsList.length ? iconsList[index] : Icons.apps;
  }

  Color _getIconColor(int index) {
    // Asignar diferentes colores según el índice
    final colorsList = [
      Colors.black,
      Colors.black87,
      Colors.amber,
      Colors.blue,
      Colors.red,
      Colors.green,
      Colors.yellow,
      Colors.purple,
      Colors.orange,
      Colors.pink,
      Colors.teal,
      Colors.cyan,
    ];

    return index < colorsList.length ? colorsList[index] : Colors.grey;
  }
}
