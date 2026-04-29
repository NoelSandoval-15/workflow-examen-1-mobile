import '../domain/notification_model.dart';

class NotificationService {
  Future<List<NotificationModel>> getClientNotifications() async {
    return [
      NotificationModel(
        id: '1',
        title: 'Tramite actualizado',
        message: 'Tu solicitud paso a Revision Tecnica',
        createdAt: DateTime(2026, 4, 23, 14, 30),
        isRead: true,
      ),
      NotificationModel(
        id: '2',
        title: 'Documento requerido',
        message: 'Se necesita certificado adicional',
        createdAt: DateTime(2026, 4, 22, 10, 15),
      ),
      NotificationModel(
        id: '3',
        title: 'Tramite finalizado',
        message: 'Certificado de Residencia listo para retirar',
        createdAt: DateTime(2026, 4, 20, 16, 45),
        isRead: true,
      ),
    ];
  }
}
