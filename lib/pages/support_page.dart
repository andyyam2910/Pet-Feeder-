import 'package:flutter/material.dart';

class SupportPage extends StatelessWidget {
  const SupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Soporte Técnico')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Icon(Icons.support_agent, size: 100, color: Colors.blueAccent),
            const SizedBox(height: 20),
            const Text(
              '¿Necesitas ayuda?',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Si tienes problemas con tu dispositivo o la aplicación, contáctanos a través de los siguientes medios:',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 30),
            const Card(
              elevation: 3,
              child: ListTile(
                leading: Icon(Icons.email, color: Colors.red),
                title: Text('Correo Electrónico'),
                subtitle: Text('paola.yamaca@ucb.edu.bo'),
              ),
            ),
            const SizedBox(height: 10),
            const Card(
              elevation: 3,
              child: ListTile(
                leading: Icon(Icons.phone, color: Colors.green),
                title: Text('WhatsApp '),
                subtitle: Text('+591 77703186'),
              ),
            ),
            const Spacer(),
            const Text('Horario de atención: Lun-Vie 9:00 - 18:00', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}