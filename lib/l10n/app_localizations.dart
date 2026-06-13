import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In es, this message translates to:
  /// **'FinanceFlow'**
  String get appTitle;

  /// No description provided for @preferences.
  ///
  /// In es, this message translates to:
  /// **'Preferencias'**
  String get preferences;

  /// No description provided for @appTagline.
  ///
  /// In es, this message translates to:
  /// **'Gestiona tus finanzas de forma inteligente'**
  String get appTagline;

  /// No description provided for @loginTitle.
  ///
  /// In es, this message translates to:
  /// **'Iniciar Sesión'**
  String get loginTitle;

  /// No description provided for @registerTitle.
  ///
  /// In es, this message translates to:
  /// **'Registrarse'**
  String get registerTitle;

  /// No description provided for @email.
  ///
  /// In es, this message translates to:
  /// **'Correo electrónico'**
  String get email;

  /// No description provided for @password.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get password;

  /// No description provided for @confirmPassword.
  ///
  /// In es, this message translates to:
  /// **'Confirmar contraseña'**
  String get confirmPassword;

  /// No description provided for @name.
  ///
  /// In es, this message translates to:
  /// **'Nombre completo'**
  String get name;

  /// No description provided for @loginButton.
  ///
  /// In es, this message translates to:
  /// **'Iniciar Sesión'**
  String get loginButton;

  /// No description provided for @registerButton.
  ///
  /// In es, this message translates to:
  /// **'Crear Cuenta'**
  String get registerButton;

  /// No description provided for @noAccount.
  ///
  /// In es, this message translates to:
  /// **'¿No tienes cuenta? '**
  String get noAccount;

  /// No description provided for @signUp.
  ///
  /// In es, this message translates to:
  /// **'Regístrate'**
  String get signUp;

  /// No description provided for @haveAccount.
  ///
  /// In es, this message translates to:
  /// **'¿Ya tienes cuenta? '**
  String get haveAccount;

  /// No description provided for @signIn.
  ///
  /// In es, this message translates to:
  /// **'Inicia sesión'**
  String get signIn;

  /// No description provided for @loginSuccess.
  ///
  /// In es, this message translates to:
  /// **'¡Inicio de sesión exitoso!'**
  String get loginSuccess;

  /// No description provided for @loginError.
  ///
  /// In es, this message translates to:
  /// **'Error de Ingreso'**
  String get loginError;

  /// No description provided for @emailRequired.
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu correo electrónico'**
  String get emailRequired;

  /// No description provided for @emailInvalid.
  ///
  /// In es, this message translates to:
  /// **'Ingresa un correo electrónico válido'**
  String get emailInvalid;

  /// No description provided for @passwordRequired.
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu contraseña'**
  String get passwordRequired;

  /// No description provided for @passwordMin.
  ///
  /// In es, this message translates to:
  /// **'La contraseña debe tener al menos 6 caracteres'**
  String get passwordMin;

  /// No description provided for @nameRequired.
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu nombre'**
  String get nameRequired;

  /// No description provided for @nameMin.
  ///
  /// In es, this message translates to:
  /// **'El nombre debe tener al menos 3 caracteres'**
  String get nameMin;

  /// No description provided for @passwordMismatch.
  ///
  /// In es, this message translates to:
  /// **'Las contraseñas no coinciden'**
  String get passwordMismatch;

  /// No description provided for @dashboard.
  ///
  /// In es, this message translates to:
  /// **'Inicio'**
  String get dashboard;

  /// No description provided for @statistics.
  ///
  /// In es, this message translates to:
  /// **'Estadísticas'**
  String get statistics;

  /// No description provided for @allTransactions.
  ///
  /// In es, this message translates to:
  /// **'Ver Todos'**
  String get allTransactions;

  /// No description provided for @profile.
  ///
  /// In es, this message translates to:
  /// **'Perfil'**
  String get profile;

  /// No description provided for @createMovement.
  ///
  /// In es, this message translates to:
  /// **'Crear Movimiento'**
  String get createMovement;

  /// No description provided for @editMovement.
  ///
  /// In es, this message translates to:
  /// **'Editar Movimiento'**
  String get editMovement;

  /// No description provided for @income.
  ///
  /// In es, this message translates to:
  /// **'Ingreso'**
  String get income;

  /// No description provided for @expense.
  ///
  /// In es, this message translates to:
  /// **'Gasto'**
  String get expense;

  /// No description provided for @concept.
  ///
  /// In es, this message translates to:
  /// **'Nombre / Concepto'**
  String get concept;

  /// No description provided for @amount.
  ///
  /// In es, this message translates to:
  /// **'Valor / Monto (\$)'**
  String get amount;

  /// No description provided for @category.
  ///
  /// In es, this message translates to:
  /// **'Categoría'**
  String get category;

  /// No description provided for @customCategory.
  ///
  /// In es, this message translates to:
  /// **'Especificar categoría personalizada'**
  String get customCategory;

  /// No description provided for @description.
  ///
  /// In es, this message translates to:
  /// **'Descripción (Opcional)'**
  String get description;

  /// No description provided for @dateTime.
  ///
  /// In es, this message translates to:
  /// **'Fecha y hora del movimiento'**
  String get dateTime;

  /// No description provided for @save.
  ///
  /// In es, this message translates to:
  /// **'Guardar movimiento'**
  String get save;

  /// No description provided for @update.
  ///
  /// In es, this message translates to:
  /// **'Actualizar registro'**
  String get update;

  /// No description provided for @cancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In es, this message translates to:
  /// **'Confirmar'**
  String get confirm;

  /// No description provided for @delete.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In es, this message translates to:
  /// **'Editar'**
  String get edit;

  /// No description provided for @accept.
  ///
  /// In es, this message translates to:
  /// **'Aceptar'**
  String get accept;

  /// No description provided for @understood.
  ///
  /// In es, this message translates to:
  /// **'Entendido'**
  String get understood;

  /// No description provided for @currentBalance.
  ///
  /// In es, this message translates to:
  /// **'Balance Actual'**
  String get currentBalance;

  /// No description provided for @totalIncome.
  ///
  /// In es, this message translates to:
  /// **'Ingresos'**
  String get totalIncome;

  /// No description provided for @totalExpense.
  ///
  /// In es, this message translates to:
  /// **'Gastos'**
  String get totalExpense;

  /// No description provided for @calendarMovements.
  ///
  /// In es, this message translates to:
  /// **'Calendario de Movimientos'**
  String get calendarMovements;

  /// No description provided for @flowComparison.
  ///
  /// In es, this message translates to:
  /// **'Comparativa de Flujos'**
  String get flowComparison;

  /// No description provided for @expenseByCategory.
  ///
  /// In es, this message translates to:
  /// **'Gastos por Categoría'**
  String get expenseByCategory;

  /// No description provided for @searchTransactions.
  ///
  /// In es, this message translates to:
  /// **'Buscar movimientos...'**
  String get searchTransactions;

  /// No description provided for @filterAll.
  ///
  /// In es, this message translates to:
  /// **'Todos'**
  String get filterAll;

  /// No description provided for @filterIncome.
  ///
  /// In es, this message translates to:
  /// **'Ingresos'**
  String get filterIncome;

  /// No description provided for @filterExpense.
  ///
  /// In es, this message translates to:
  /// **'Gastos'**
  String get filterExpense;

  /// No description provided for @noTransactions.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay movimientos'**
  String get noTransactions;

  /// No description provided for @noTransactionsDesc.
  ///
  /// In es, this message translates to:
  /// **'Crea tu primer movimiento financiero para empezar a llevar el control.'**
  String get noTransactionsDesc;

  /// No description provided for @noResults.
  ///
  /// In es, this message translates to:
  /// **'Sin resultados'**
  String get noResults;

  /// No description provided for @noResultsDesc.
  ///
  /// In es, this message translates to:
  /// **'No se encontraron movimientos que coincidan con tu búsqueda.'**
  String get noResultsDesc;

  /// No description provided for @swipeToDelete.
  ///
  /// In es, this message translates to:
  /// **'Desliza para eliminar'**
  String get swipeToDelete;

  /// No description provided for @swipeToEdit.
  ///
  /// In es, this message translates to:
  /// **'Desliza para editar'**
  String get swipeToEdit;

  /// No description provided for @deleteConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar movimiento?'**
  String get deleteConfirm;

  /// No description provided for @deleteConfirmDesc.
  ///
  /// In es, this message translates to:
  /// **'Esta acción no se puede deshacer.'**
  String get deleteConfirmDesc;

  /// No description provided for @movementCreated.
  ///
  /// In es, this message translates to:
  /// **'Movimiento creado correctamente.'**
  String get movementCreated;

  /// No description provided for @movementUpdated.
  ///
  /// In es, this message translates to:
  /// **'Movimiento actualizado correctamente.'**
  String get movementUpdated;

  /// No description provided for @movementDeleted.
  ///
  /// In es, this message translates to:
  /// **'Movimiento eliminado.'**
  String get movementDeleted;

  /// No description provided for @error.
  ///
  /// In es, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @logout.
  ///
  /// In es, this message translates to:
  /// **'Cerrar Sesión'**
  String get logout;

  /// No description provided for @logoutConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Deseas cerrar sesión?'**
  String get logoutConfirm;

  /// No description provided for @logoutConfirmDesc.
  ///
  /// In es, this message translates to:
  /// **'Tendrás que iniciar sesión nuevamente.'**
  String get logoutConfirmDesc;

  /// No description provided for @userInfo.
  ///
  /// In es, this message translates to:
  /// **'Información del usuario'**
  String get userInfo;

  /// No description provided for @language.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get language;

  /// No description provided for @theme.
  ///
  /// In es, this message translates to:
  /// **'Tema'**
  String get theme;

  /// No description provided for @darkMode.
  ///
  /// In es, this message translates to:
  /// **'Modo oscuro'**
  String get darkMode;

  /// No description provided for @lightMode.
  ///
  /// In es, this message translates to:
  /// **'Modo claro'**
  String get lightMode;

  /// No description provided for @spanish.
  ///
  /// In es, this message translates to:
  /// **'Español'**
  String get spanish;

  /// No description provided for @english.
  ///
  /// In es, this message translates to:
  /// **'Inglés'**
  String get english;

  /// No description provided for @recentMovements.
  ///
  /// In es, this message translates to:
  /// **'Movimientos Recientes'**
  String get recentMovements;

  /// No description provided for @viewAll.
  ///
  /// In es, this message translates to:
  /// **'Ver todos'**
  String get viewAll;

  /// No description provided for @noRecentMovements.
  ///
  /// In es, this message translates to:
  /// **'No hay movimientos recientes'**
  String get noRecentMovements;

  /// No description provided for @conceptRequired.
  ///
  /// In es, this message translates to:
  /// **'Ingresa un concepto'**
  String get conceptRequired;

  /// No description provided for @conceptMin.
  ///
  /// In es, this message translates to:
  /// **'Debe tener al menos 3 caracteres'**
  String get conceptMin;

  /// No description provided for @amountRequired.
  ///
  /// In es, this message translates to:
  /// **'Ingresa un valor'**
  String get amountRequired;

  /// No description provided for @amountInvalid.
  ///
  /// In es, this message translates to:
  /// **'Ingresa un monto válido mayor a 0'**
  String get amountInvalid;

  /// No description provided for @categoryRequired.
  ///
  /// In es, this message translates to:
  /// **'Escribe el nombre de la categoría'**
  String get categoryRequired;

  /// No description provided for @dayMovements.
  ///
  /// In es, this message translates to:
  /// **'Movimientos del {date}'**
  String dayMovements(String date);

  /// No description provided for @greeting.
  ///
  /// In es, this message translates to:
  /// **'Hola, {name}'**
  String greeting(String name);

  /// No description provided for @hello.
  ///
  /// In es, this message translates to:
  /// **'Hola,'**
  String get hello;

  /// No description provided for @deleteConfirmDescFull.
  ///
  /// In es, this message translates to:
  /// **'Esta acción no se puede deshacer.'**
  String get deleteConfirmDescFull;

  /// No description provided for @startRecording.
  ///
  /// In es, this message translates to:
  /// **'Comienza a registrar tus ingresos y gastos presionando el botón \"+\" de la esquina inferior.'**
  String get startRecording;

  /// No description provided for @noRecordsInCategory.
  ///
  /// In es, this message translates to:
  /// **'No existen registros en esta categoría aún.'**
  String get noRecordsInCategory;

  /// No description provided for @errorDeleting.
  ///
  /// In es, this message translates to:
  /// **'Error al eliminar'**
  String get errorDeleting;

  /// No description provided for @recordsOf.
  ///
  /// In es, this message translates to:
  /// **'Movimientos del'**
  String get recordsOf;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
