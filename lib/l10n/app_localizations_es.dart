// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'FinanceFlow';

  @override
  String get preferences => 'Preferencias';

  @override
  String get appTagline => 'Gestiona tus finanzas de forma inteligente';

  @override
  String get loginTitle => 'Iniciar Sesión';

  @override
  String get registerTitle => 'Registrarse';

  @override
  String get email => 'Correo electrónico';

  @override
  String get password => 'Contraseña';

  @override
  String get confirmPassword => 'Confirmar contraseña';

  @override
  String get name => 'Nombre completo';

  @override
  String get loginButton => 'Iniciar Sesión';

  @override
  String get registerButton => 'Crear Cuenta';

  @override
  String get noAccount => '¿No tienes cuenta? ';

  @override
  String get signUp => 'Regístrate';

  @override
  String get haveAccount => '¿Ya tienes cuenta? ';

  @override
  String get signIn => 'Inicia sesión';

  @override
  String get loginSuccess => '¡Inicio de sesión exitoso!';

  @override
  String get loginError => 'Error de Ingreso';

  @override
  String get emailRequired => 'Ingresa tu correo electrónico';

  @override
  String get emailInvalid => 'Ingresa un correo electrónico válido';

  @override
  String get passwordRequired => 'Ingresa tu contraseña';

  @override
  String get passwordMin => 'La contraseña debe tener al menos 6 caracteres';

  @override
  String get nameRequired => 'Ingresa tu nombre';

  @override
  String get nameMin => 'El nombre debe tener al menos 3 caracteres';

  @override
  String get passwordMismatch => 'Las contraseñas no coinciden';

  @override
  String get dashboard => 'Inicio';

  @override
  String get statistics => 'Estadísticas';

  @override
  String get allTransactions => 'Ver Todos';

  @override
  String get profile => 'Perfil';

  @override
  String get createMovement => 'Crear Movimiento';

  @override
  String get editMovement => 'Editar Movimiento';

  @override
  String get income => 'Ingreso';

  @override
  String get expense => 'Gasto';

  @override
  String get concept => 'Nombre / Concepto';

  @override
  String get amount => 'Valor / Monto (\$)';

  @override
  String get category => 'Categoría';

  @override
  String get customCategory => 'Especificar categoría personalizada';

  @override
  String get description => 'Descripción (Opcional)';

  @override
  String get dateTime => 'Fecha y hora del movimiento';

  @override
  String get save => 'Guardar movimiento';

  @override
  String get update => 'Actualizar registro';

  @override
  String get cancel => 'Cancelar';

  @override
  String get confirm => 'Confirmar';

  @override
  String get delete => 'Eliminar';

  @override
  String get edit => 'Editar';

  @override
  String get accept => 'Aceptar';

  @override
  String get understood => 'Entendido';

  @override
  String get currentBalance => 'Balance Actual';

  @override
  String get totalIncome => 'Ingresos';

  @override
  String get totalExpense => 'Gastos';

  @override
  String get calendarMovements => 'Calendario de Movimientos';

  @override
  String get flowComparison => 'Comparativa de Flujos';

  @override
  String get expenseByCategory => 'Gastos por Categoría';

  @override
  String get searchTransactions => 'Buscar movimientos...';

  @override
  String get filterAll => 'Todos';

  @override
  String get filterIncome => 'Ingresos';

  @override
  String get filterExpense => 'Gastos';

  @override
  String get noTransactions => 'Aún no hay movimientos';

  @override
  String get noTransactionsDesc =>
      'Crea tu primer movimiento financiero para empezar a llevar el control.';

  @override
  String get noResults => 'Sin resultados';

  @override
  String get noResultsDesc =>
      'No se encontraron movimientos que coincidan con tu búsqueda.';

  @override
  String get swipeToDelete => 'Desliza para eliminar';

  @override
  String get swipeToEdit => 'Desliza para editar';

  @override
  String get deleteConfirm => '¿Eliminar movimiento?';

  @override
  String get deleteConfirmDesc => 'Esta acción no se puede deshacer.';

  @override
  String get movementCreated => 'Movimiento creado correctamente.';

  @override
  String get movementUpdated => 'Movimiento actualizado correctamente.';

  @override
  String get movementDeleted => 'Movimiento eliminado.';

  @override
  String get error => 'Error';

  @override
  String get logout => 'Cerrar Sesión';

  @override
  String get logoutConfirm => '¿Deseas cerrar sesión?';

  @override
  String get logoutConfirmDesc => 'Tendrás que iniciar sesión nuevamente.';

  @override
  String get userInfo => 'Información del usuario';

  @override
  String get language => 'Idioma';

  @override
  String get theme => 'Tema';

  @override
  String get darkMode => 'Modo oscuro';

  @override
  String get lightMode => 'Modo claro';

  @override
  String get spanish => 'Español';

  @override
  String get english => 'Inglés';

  @override
  String get recentMovements => 'Movimientos Recientes';

  @override
  String get viewAll => 'Ver todos';

  @override
  String get noRecentMovements => 'No hay movimientos recientes';

  @override
  String get conceptRequired => 'Ingresa un concepto';

  @override
  String get conceptMin => 'Debe tener al menos 3 caracteres';

  @override
  String get amountRequired => 'Ingresa un valor';

  @override
  String get amountInvalid => 'Ingresa un monto válido mayor a 0';

  @override
  String get categoryRequired => 'Escribe el nombre de la categoría';

  @override
  String dayMovements(String date) {
    return 'Movimientos del $date';
  }

  @override
  String greeting(String name) {
    return 'Hola, $name';
  }

  @override
  String get hello => 'Hola,';

  @override
  String get deleteConfirmDescFull => 'Esta acción no se puede deshacer.';

  @override
  String get startRecording =>
      'Comienza a registrar tus ingresos y gastos presionando el botón \"+\" de la esquina inferior.';

  @override
  String get noRecordsInCategory =>
      'No existen registros en esta categoría aún.';

  @override
  String get errorDeleting => 'Error al eliminar';

  @override
  String get recordsOf => 'Movimientos del';
}
