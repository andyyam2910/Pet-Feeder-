import 'package:crud_pet_feeder/services/auth_services.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AjustesPage extends StatefulWidget {
  const AjustesPage({super.key});

  @override
  State<AjustesPage> createState() => _AjustesPageState();
}

class _AjustesPageState extends State<AjustesPage> {
  bool _notificacionesEnabled = true;

  @override
  void initState() {
    super.initState();
    _cargarPreferencias();
  }

  Future<void> _cargarPreferencias() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _notificacionesEnabled = prefs.getBool('notif_enabled') ?? true;
    });
  }

  Future<void> _guardarPreferencia(bool valor) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('notif_enabled', valor);
  }

  void _showLogoutConfirmation(BuildContext context, AuthService authService) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Cerrar Sesión'),
          content: const Text('¿Estás seguro de que quieres cerrar sesión?'),
          actions: [
            TextButton(
              child: const Text('Cancelar'),
              onPressed: () => Navigator.of(dialogContext).pop(),
            ),
            TextButton(
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Cerrar Sesión'),
              onPressed: () {
                Navigator.of(dialogContext).pop();
                authService.signOut();
                if (context.mounted) {
                  Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
                }
              },
            ),
          ],
        );
      },
    );
  }

  // Widget auxiliar para los encabezados de sección
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 14, // Tamaño estándar y legible
          fontWeight: FontWeight.bold,
          color: Colors.blueGrey,
          letterSpacing: 1.0,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajustes'),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 20),
        children: [
          
          // --- SECCIÓN CUENTA ---
          _buildSectionHeader('Cuenta'),
          
          ListTile(
            leading: const Icon(Icons.email, color: Colors.blue),
            title: const Text('Correo Electrónico'),
            subtitle: Text(authService.user?.email ?? 'No disponible'),
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Cerrar Sesión'),
            onTap: () => _showLogoutConfirmation(context, authService),
          ),

          const Divider(height: 30, indent: 16, endIndent: 16),

          // --- SECCIÓN NOTIFICACIONES ---
          _buildSectionHeader('Notificaciones'),
          
          SwitchListTile(
            secondary: Icon(
              _notificacionesEnabled ? Icons.notifications_active : Icons.notifications_off,
              color: _notificacionesEnabled ? Colors.green : Colors.grey,
            ),
            title: const Text('Alertas de dispensado'),
            subtitle: const Text('Notificar cuando se sirva comida'),
            value: _notificacionesEnabled,
            onChanged: (bool value) {
              setState(() {
                _notificacionesEnabled = value;
              });
              _guardarPreferencia(value);
            },
          ),

          const Divider(height: 30, indent: 16, endIndent: 16),

          // --- SECCIÓN AYUDA ---
          _buildSectionHeader('Ayuda'),
          
          ListTile(
            leading: const Icon(Icons.support_agent),
            title: const Text('Soporte Técnico'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => Navigator.pushNamed(context, '/soporte'),
          ),
          ListTile(
            leading: const Icon(Icons.quiz),
            title: const Text('Preguntas Frecuentes (FAQs)'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => Navigator.pushNamed(context, '/faq'),
          ),
          
          const Divider(height: 30, indent: 16, endIndent: 16),
          
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('Acerca de Pet Feeder+'),
            subtitle: const Text('v1.0.0'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}