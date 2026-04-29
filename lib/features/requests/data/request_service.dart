import '../domain/request_model.dart';
import '../domain/request_step_model.dart';

class RequestService {
  static final List<RequestModel> _requests = [
    RequestModel(
      id: '1',
      code: 'LC-2026-00487',
      title: 'Solicitud de Licencia de Construccion',
      status: 'En Revision',
      startDate: DateTime(2026, 4, 15),
      currentOffice: 'Revision Tecnica',
      progress: 0.6,
      description:
          'Solicitud de licencia para construccion de vivienda unifamiliar de 2 plantas',
      responsible: 'Ing. Carlos Mendez',
    ),
    RequestModel(
      id: '2',
      code: 'POC-2026-00891',
      title: 'Permiso de Operacion Comercial',
      status: 'Pendiente Documentacion',
      startDate: DateTime(2026, 4, 18),
      currentOffice: 'Revision Documental',
      progress: 0.25,
      description: 'Permiso para habilitacion de actividad comercial.',
      responsible: 'Luis Ramirez',
    ),
    RequestModel(
      id: '3',
      code: 'CR-2026-01203',
      title: 'Certificado de Residencia',
      status: 'Finalizado',
      startDate: DateTime(2026, 4, 10),
      currentOffice: 'Finalizado',
      progress: 1,
      description: 'Certificado de residencia listo para retirar.',
      responsible: 'Ana Torres',
      isFinished: true,
    ),
  ];

  Future<List<RequestModel>> getClientRequests() async {
    return _requests;
  }

  Future<RequestModel> getRequestById(String id) async {
    return _requests.firstWhere((request) => request.id == id);
  }

  Future<List<RequestStepModel>> getRequestSteps(String requestId) async {
    return [
      RequestStepModel(
        title: 'Mesa de Partes',
        status: 'Completado',
        isCompleted: true,
        isCurrent: false,
        date: DateTime(2026, 4, 15, 9, 30),
        responsible: 'Ana Torres',
      ),
      RequestStepModel(
        title: 'Revision Documental',
        status: 'Completado',
        isCompleted: true,
        isCurrent: false,
        date: DateTime(2026, 4, 16, 14, 20),
        responsible: 'Luis Ramirez',
      ),
      RequestStepModel(
        title: 'Revision Tecnica',
        status: 'En curso',
        isCompleted: false,
        isCurrent: true,
        date: DateTime(2026, 4, 19, 11, 15),
        responsible: 'Ing. Carlos Mendez',
      ),
      const RequestStepModel(
        title: 'Aprobacion Final',
        status: 'Pendiente',
        isCompleted: false,
        isCurrent: false,
      ),
      const RequestStepModel(
        title: 'Emision de Licencia',
        status: 'Pendiente',
        isCompleted: false,
        isCurrent: false,
      ),
    ];
  }
}
