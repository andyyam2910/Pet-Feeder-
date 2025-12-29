import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crud_pet_feeder/models/schedule.dart';
import 'package:crud_pet_feeder/services/auth_services.dart';
import 'package:flutter/material.dart';

class ScheduleService with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  // Variable para guardar el servicio de autenticación
  AuthService? _authService;
  
  Stream<List<Schedule>>? _schedulesStream;

  // Constructor: Recibe la autenticación al crearse
  ScheduleService(this._authService) {
    if (_authService?.user != null) {
      print("🔔 ScheduleService INICIADO con usuario: ${_authService!.user!.uid}");
      _initSchedulesStream(_authService!.user!.uid);
    } else {
      print("⚠️ ScheduleService INICIADO SIN USUARIO");
    }
    _authService?.addListener(_onAuthChanged);
  }

  Stream<List<Schedule>>? get schedulesStream => _schedulesStream;

  void _onAuthChanged() {
    final user = _authService?.user;
    if (user != null) {
      _initSchedulesStream(user.uid);
    } else {
      _schedulesStream = null;
    }
    notifyListeners();
  }

  void _initSchedulesStream(String userId) {
    final path = 'users/$userId/schedules';
    _schedulesStream = _firestore.collection(path).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Schedule.fromMap(doc.id, doc.data());
      }).toList();
    });
  }

  // --- EL MÉTODO QUE NOS INTERESA ---
  Future<void> addSchedule(Schedule schedule) async {
    // 1. Verificar Usuario
    final userId = _authService?.user?.uid;
    
    if (userId == null) {
      print("❌ ERROR CRÍTICO: Intentando guardar sin usuario logueado.");
      return;
    }

    final path = 'users/$userId/schedules';
    print("⏳ Intentando escribir en: $path");
    print("📦 Datos: ${schedule.toMap()}");

    try {
      // 2. Intentar escribir en Firebase
      await _firestore.collection(path).add(schedule.toMap());
      print("✅ ¡ÉXITO! Horario guardado en Firebase.");
    } catch (e) {
      // 3. Si falla, IMPRIMIR EL ERROR
      print("❌ ERROR DE FIREBASE: $e");
      // Revisa si dice "permission-denied" o algo así
      throw e; 
    }
  }

  // ... (Resto de métodos update/delete igual de importantes)
  
  Future<void> updateSchedule(Schedule schedule) async {
      final userId = _authService?.user?.uid;
      if (userId == null) return;
      try {
        await _firestore.collection('users/$userId/schedules').doc(schedule.id).update(schedule.toMap());
        print("✅ Actualizado correctamente");
      } catch (e) {
        print("❌ Error al actualizar: $e");
      }
  }
  
  Future<void> updateScheduleEnabled(String scheduleId, bool isEnabled) async {
      final userId = _authService?.user?.uid;
      if (userId == null) return;
      try {
        await _firestore.collection('users/$userId/schedules').doc(scheduleId).update({'isEnabled': isEnabled});
        print("✅ Estado cambiado a $isEnabled");
      } catch (e) {
         print("❌ Error al cambiar estado: $e");
      }
  }

  Future<void> deleteSchedule(String scheduleId) async {
      final userId = _authService?.user?.uid;
      if (userId == null) return;
      try {
        await _firestore.collection('users/$userId/schedules').doc(scheduleId).delete();
         print("✅ Borrado correctamente");
      } catch (e) {
         print("❌ Error al borrar: $e");
      }
  }

  @override
  void dispose() {
    _authService?.removeListener(_onAuthChanged);
    super.dispose();
  }
}