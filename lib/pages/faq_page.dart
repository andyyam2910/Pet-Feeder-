import 'package:flutter/material.dart';

class FaqPage extends StatelessWidget {
  const FaqPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Preguntas Frecuentes')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: const [
          // 1. Conexión (CORREGIDO: WiFiManager)
          ExpansionTile(
            title: Text('¿Cómo conecto mi Pet Feeder al WiFi?', style: TextStyle(fontWeight: FontWeight.bold)),
            children: [
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Text('El dispositivo intentará conectarse a la última red guardada. Si es la primera vez o cambiaste de red, busca en tu teléfono la red WiFi llamada "PetFeeder Setup" y conéctate a ella para configurar tus credenciales.'),
              ),
            ],
          ),
          
          // 2. Problemas de dispensado
          ExpansionTile(
            title: Text('¿Qué hago si no sale comida?', style: TextStyle(fontWeight: FontWeight.bold)),
            children: [
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Text('Verifique que la tolva tenga alimento suficiente. Si el depósito está lleno y aun así no dispensa, por favor contacte a soporte técnico.'),
              ),
            ],
          ),
          
          // 3. Tipos de Croqueta
          ExpansionTile(
            title: Text('¿Puedo usar cualquier tipo de croqueta?', style: TextStyle(fontWeight: FontWeight.bold)),
            children: [
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Text('Sí, absolutamente. Los Tipos A, B y C que mostramos son solo referencias de tamaño para calibrar el tiempo del motor. Puedes usar cualquier marca; simplemente selecciona el tipo en la app que más se parezca en tamaño al grano que usas.'),
              ),
            ],
          ),
          
          // 4. Corte de Luz
          ExpansionTile(
            title: Text('¿Qué pasa si se corta la luz?', style: TextStyle(fontWeight: FontWeight.bold)),
            children: [
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Text('El dispositivo se apagará. Al volver la luz, se reiniciará automáticamente y se volverá a conectar al WiFi para retomar su funcionamiento normal.'),
              ),
            ],
          ),
          
          // 5. Funcionamiento Offline
          ExpansionTile(
            title: Text('¿El dispositivo funciona sin WiFi?', style: TextStyle(fontWeight: FontWeight.bold)),
            children: [
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Text('No. El dispositivo necesita una conexión constante a internet para sincronizar la hora, recibir tus comandos y leer los horarios programados desde la nube.'),
              ),
            ],
          ),

          // 6. Gestión de Horarios
          ExpansionTile(
            title: Text('¿Cómo borro o edito un horario?', style: TextStyle(fontWeight: FontWeight.bold)),
            children: [
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Text('Ve a la sección "Programar Horarios". Para borrar, presiona el icono de basura rojo a la derecha del horario. Para editar, simplemente toca sobre la tarjeta del horario y se abrirá el formulario con los datos actuales.'),
              ),
            ],
          ),

          // 7. Limpieza
          ExpansionTile(
            title: Text('¿Cómo limpio el depósito?', style: TextStyle(fontWeight: FontWeight.bold)),
            children: [
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Text('El depósito y el plato son desmontables. Lávelos con agua y jabón suave. Asegúrese de que estén completamente secos antes de volver a colocarlos en la base electrónica para evitar daños en el motor.'),
              ),
            ],
          ),

          // 8. Notificaciones
          ExpansionTile(
            title: Text('¿Por qué no me llegan las notificaciones?', style: TextStyle(fontWeight: FontWeight.bold)),
            children: [
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Text('Asegúrese de haber dado permisos de notificación a la app. Además, verifique en la sección "Ajustes" que el interruptor de "Activar notificaciones" esté encendido.'),
              ),
            ],
          ),

          // 9. Niveles de Sensores
          ExpansionTile(
            title: Text('Los niveles de agua/comida no cambian', style: TextStyle(fontWeight: FontWeight.bold)),
            children: [
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Text('El dispositivo actualiza los niveles cada 15 segundos. Si acaba de rellenar el depósito, espere un momento para que la aplicación reciba el nuevo dato.'),
              ),
            ],
          ),

          // 10. Cambio de Red
          ExpansionTile(
            title: Text('¿Cómo cambio la red WiFi?', style: TextStyle(fontWeight: FontWeight.bold)),
            children: [
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Text('Si cambias de router o contraseña, el dispositivo no podrá conectarse. Automáticamente activará el modo "PetFeeder Setup". Conéctate a esa red desde tu celular para ingresar la nueva contraseña.'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}