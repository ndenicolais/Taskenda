import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_it.dart';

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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('it'),
  ];

  /// No description provided for @settingsAppearanceTitle.
  ///
  /// In it, this message translates to:
  /// **'Aspetto'**
  String get settingsAppearanceTitle;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In it, this message translates to:
  /// **'Sistema'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In it, this message translates to:
  /// **'Chiaro'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In it, this message translates to:
  /// **'Scuro'**
  String get settingsThemeDark;

  /// No description provided for @settingsLanguageTitle.
  ///
  /// In it, this message translates to:
  /// **'Lingua'**
  String get settingsLanguageTitle;

  /// No description provided for @settingsStartScreenTitle.
  ///
  /// In it, this message translates to:
  /// **'Schermata iniziale'**
  String get settingsStartScreenTitle;

  /// No description provided for @settingsStartScreenSubtitle.
  ///
  /// In it, this message translates to:
  /// **'La sezione che vedi quando apri l\'app'**
  String get settingsStartScreenSubtitle;

  /// No description provided for @settingsNotificationsTitle.
  ///
  /// In it, this message translates to:
  /// **'Notifiche'**
  String get settingsNotificationsTitle;

  /// No description provided for @settingsDefaultAlertTime.
  ///
  /// In it, this message translates to:
  /// **'Avviso il giorno stesso'**
  String get settingsDefaultAlertTime;

  /// No description provided for @settingsDefaultAlertTimeSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Per eventi di tutto il giorno, compleanni e onomastici; è anche l\'orario proposto per le scadenze dei task'**
  String get settingsDefaultAlertTimeSubtitle;

  /// No description provided for @settingsDayBeforeAlertTime.
  ///
  /// In it, this message translates to:
  /// **'Avviso il giorno prima'**
  String get settingsDayBeforeAlertTime;

  /// No description provided for @settingsDayBeforeAlertTimeSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Per eventi di tutto il giorno, compleanni e onomastici'**
  String get settingsDayBeforeAlertTimeSubtitle;

  /// No description provided for @settingsLanguageSystem.
  ///
  /// In it, this message translates to:
  /// **'Sistema'**
  String get settingsLanguageSystem;

  /// No description provided for @changelog_dialog_title.
  ///
  /// In it, this message translates to:
  /// **'Novità'**
  String get changelog_dialog_title;

  /// No description provided for @changelog_dialog_close.
  ///
  /// In it, this message translates to:
  /// **'Chiudi'**
  String get changelog_dialog_close;

  /// No description provided for @changelog_section_added.
  ///
  /// In it, this message translates to:
  /// **'Novità'**
  String get changelog_section_added;

  /// No description provided for @changelog_section_improved.
  ///
  /// In it, this message translates to:
  /// **'Miglioramenti'**
  String get changelog_section_improved;

  /// No description provided for @changelog_section_fixed.
  ///
  /// In it, this message translates to:
  /// **'Correzioni'**
  String get changelog_section_fixed;

  /// No description provided for @changelog_section_security.
  ///
  /// In it, this message translates to:
  /// **'Sicurezza'**
  String get changelog_section_security;

  /// No description provided for @changelog_b3_1.
  ///
  /// In it, this message translates to:
  /// **'Le note si salvano mentre scrivi: chi condivide la nota vede le modifiche dopo pochi secondi, senza aspettare che tu la chiuda'**
  String get changelog_b3_1;

  /// No description provided for @changelog_b3_2.
  ///
  /// In it, this message translates to:
  /// **'Se tu e un\'altra persona modificate la stessa nota condivisa nello stesso momento, le modifiche di entrambi vengono unite invece di sovrascriversi'**
  String get changelog_b3_2;

  /// No description provided for @changelog_b3_3.
  ///
  /// In it, this message translates to:
  /// **'Note, attività ed eventi condivisi mostrano un pallino quando un\'altra persona li ha modificati, finché non li apri; aprendoli vedi chi ha fatto l\'ultima modifica'**
  String get changelog_b3_3;

  /// No description provided for @changelog_b2_1.
  ///
  /// In it, this message translates to:
  /// **'Puoi duplicare un evento: si apre già compilato, con un pulsante per spostarlo a oggi'**
  String get changelog_b2_1;

  /// No description provided for @changelog_b2_2.
  ///
  /// In it, this message translates to:
  /// **'Scegliendo i partecipanti trovi subito le persone con cui hai già condiviso qualcosa'**
  String get changelog_b2_2;

  /// No description provided for @changelog_b2_3.
  ///
  /// In it, this message translates to:
  /// **'Annulla e Ripeti funzionano su tutte le note, anche modificando il testo a metà'**
  String get changelog_b2_3;

  /// No description provided for @changelog_b2_4.
  ///
  /// In it, this message translates to:
  /// **'Le modifiche a una nota non si perdono più chiudendola con il tasto indietro del telefono'**
  String get changelog_b2_4;

  /// No description provided for @commonCancel.
  ///
  /// In it, this message translates to:
  /// **'Annulla'**
  String get commonCancel;

  /// No description provided for @commonRetry.
  ///
  /// In it, this message translates to:
  /// **'Riprova'**
  String get commonRetry;

  /// No description provided for @commonEmail.
  ///
  /// In it, this message translates to:
  /// **'Email'**
  String get commonEmail;

  /// No description provided for @commonPassword.
  ///
  /// In it, this message translates to:
  /// **'Password'**
  String get commonPassword;

  /// No description provided for @commonGenericError.
  ///
  /// In it, this message translates to:
  /// **'Si è verificato un errore. Riprova.'**
  String get commonGenericError;

  /// No description provided for @loginTagline.
  ///
  /// In it, this message translates to:
  /// **'Il tuo taccuino digitale'**
  String get loginTagline;

  /// No description provided for @loginTabSignIn.
  ///
  /// In it, this message translates to:
  /// **'Accedi'**
  String get loginTabSignIn;

  /// No description provided for @loginTabRegister.
  ///
  /// In it, this message translates to:
  /// **'Registrati'**
  String get loginTabRegister;

  /// No description provided for @loginOr.
  ///
  /// In it, this message translates to:
  /// **'oppure'**
  String get loginOr;

  /// No description provided for @loginContinueWithGoogle.
  ///
  /// In it, this message translates to:
  /// **'Continua con Google'**
  String get loginContinueWithGoogle;

  /// No description provided for @loginPrivacyNotice.
  ///
  /// In it, this message translates to:
  /// **'Continuando confermi di avere almeno 14 anni e di aver letto l\'informativa sulla privacy.'**
  String get loginPrivacyNotice;

  /// No description provided for @loginForgotPassword.
  ///
  /// In it, this message translates to:
  /// **'Password dimenticata?'**
  String get loginForgotPassword;

  /// No description provided for @loginSubmitSignIn.
  ///
  /// In it, this message translates to:
  /// **'Accedi'**
  String get loginSubmitSignIn;

  /// No description provided for @loginConfirmPassword.
  ///
  /// In it, this message translates to:
  /// **'Conferma password'**
  String get loginConfirmPassword;

  /// No description provided for @loginSubmitRegister.
  ///
  /// In it, this message translates to:
  /// **'Crea account'**
  String get loginSubmitRegister;

  /// No description provided for @loginShowPassword.
  ///
  /// In it, this message translates to:
  /// **'Mostra password'**
  String get loginShowPassword;

  /// No description provided for @loginHidePassword.
  ///
  /// In it, this message translates to:
  /// **'Nascondi password'**
  String get loginHidePassword;

  /// No description provided for @loginResetEmailSent.
  ///
  /// In it, this message translates to:
  /// **'Email di reimpostazione inviata.'**
  String get loginResetEmailSent;

  /// No description provided for @loginResetTitle.
  ///
  /// In it, this message translates to:
  /// **'Reimposta password'**
  String get loginResetTitle;

  /// No description provided for @loginResetSend.
  ///
  /// In it, this message translates to:
  /// **'Invia'**
  String get loginResetSend;

  /// No description provided for @validationEmailEmpty.
  ///
  /// In it, this message translates to:
  /// **'Inserisci la tua email.'**
  String get validationEmailEmpty;

  /// No description provided for @validationEmailInvalid.
  ///
  /// In it, this message translates to:
  /// **'Formato email non valido.'**
  String get validationEmailInvalid;

  /// No description provided for @validationPasswordEmpty.
  ///
  /// In it, this message translates to:
  /// **'Inserisci la password.'**
  String get validationPasswordEmpty;

  /// No description provided for @validationPasswordTooShort.
  ///
  /// In it, this message translates to:
  /// **'Minimo 6 caratteri.'**
  String get validationPasswordTooShort;

  /// No description provided for @validationPasswordMismatch.
  ///
  /// In it, this message translates to:
  /// **'Le password non coincidono.'**
  String get validationPasswordMismatch;

  /// No description provided for @authErrorUserNotFound.
  ///
  /// In it, this message translates to:
  /// **'Nessun account trovato con questa email.'**
  String get authErrorUserNotFound;

  /// No description provided for @authErrorWrongPassword.
  ///
  /// In it, this message translates to:
  /// **'Password errata. Riprova.'**
  String get authErrorWrongPassword;

  /// No description provided for @authErrorInvalidCredential.
  ///
  /// In it, this message translates to:
  /// **'Credenziali non valide. Controlla email e password.'**
  String get authErrorInvalidCredential;

  /// No description provided for @authErrorEmailInUse.
  ///
  /// In it, this message translates to:
  /// **'Questa email è già associata a un account.'**
  String get authErrorEmailInUse;

  /// No description provided for @authErrorWeakPassword.
  ///
  /// In it, this message translates to:
  /// **'La password è troppo debole (min. 6 caratteri).'**
  String get authErrorWeakPassword;

  /// No description provided for @authErrorTooManyRequests.
  ///
  /// In it, this message translates to:
  /// **'Troppi tentativi. Riprova più tardi.'**
  String get authErrorTooManyRequests;

  /// No description provided for @authErrorNetwork.
  ///
  /// In it, this message translates to:
  /// **'Errore di rete. Controlla la connessione.'**
  String get authErrorNetwork;

  /// No description provided for @authErrorUserMismatch.
  ///
  /// In it, this message translates to:
  /// **'L\'account scelto non è quello con cui hai effettuato l\'accesso.'**
  String get authErrorUserMismatch;

  /// No description provided for @authErrorRequiresRecentLogin.
  ///
  /// In it, this message translates to:
  /// **'Per sicurezza, esci e accedi di nuovo prima di riprovare.'**
  String get authErrorRequiresRecentLogin;

  /// No description provided for @onboardingSkip.
  ///
  /// In it, this message translates to:
  /// **'Salta'**
  String get onboardingSkip;

  /// No description provided for @onboardingNext.
  ///
  /// In it, this message translates to:
  /// **'Avanti'**
  String get onboardingNext;

  /// No description provided for @onboardingStart.
  ///
  /// In it, this message translates to:
  /// **'Inizia'**
  String get onboardingStart;

  /// No description provided for @onboardingTagline.
  ///
  /// In it, this message translates to:
  /// **'Calendario · Attività · Note'**
  String get onboardingTagline;

  /// No description provided for @onboardingFeaturesTitle.
  ///
  /// In it, this message translates to:
  /// **'Tutto quello che ti serve, in un unico posto'**
  String get onboardingFeaturesTitle;

  /// No description provided for @onboardingWelcomeTitle.
  ///
  /// In it, this message translates to:
  /// **'Benvenuto in Taskenda'**
  String get onboardingWelcomeTitle;

  /// No description provided for @onboardingWelcomeBody.
  ///
  /// In it, this message translates to:
  /// **'Note, attività e calendario in un unico posto, sincronizzati sul tuo account e disponibili su tutti i tuoi dispositivi.'**
  String get onboardingWelcomeBody;

  /// No description provided for @onboardingNotesTitle.
  ///
  /// In it, this message translates to:
  /// **'Note'**
  String get onboardingNotesTitle;

  /// No description provided for @onboardingNotesBody.
  ///
  /// In it, this message translates to:
  /// **'Scrivi note con stili personalizzati, Markdown, liste di controllo e note audio. Organizzale con etichette e collegale tra loro.'**
  String get onboardingNotesBody;

  /// No description provided for @onboardingTasksTitle.
  ///
  /// In it, this message translates to:
  /// **'Attività'**
  String get onboardingTasksTitle;

  /// No description provided for @onboardingTasksBody.
  ///
  /// In it, this message translates to:
  /// **'Crea elenchi di attività con sottoattività, date e ricorrenze: se aggiungi un orario ricevi una notifica. Scorri un\'attività verso destra per completarla.'**
  String get onboardingTasksBody;

  /// No description provided for @onboardingCalendarTitle.
  ///
  /// In it, this message translates to:
  /// **'Calendario'**
  String get onboardingCalendarTitle;

  /// No description provided for @onboardingCalendarBody.
  ///
  /// In it, this message translates to:
  /// **'Pianifica eventi con vista giorno, settimana, mese, anno e programma. Importa ed esporta i tuoi calendari in formato ICS.'**
  String get onboardingCalendarBody;

  /// No description provided for @onboardingRemindersTitle.
  ///
  /// In it, this message translates to:
  /// **'Notifiche e backup'**
  String get onboardingRemindersTitle;

  /// No description provided for @onboardingRemindersBody.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi un orario ad attività ed eventi per ricevere una notifica, o un promemoria alle note. Esporta le note e crea backup manuali o automatici dalle Impostazioni.'**
  String get onboardingRemindersBody;

  /// No description provided for @onboardingWebSyncTitle.
  ///
  /// In it, this message translates to:
  /// **'Sincronizzazione e backup'**
  String get onboardingWebSyncTitle;

  /// No description provided for @onboardingWebSyncBody.
  ///
  /// In it, this message translates to:
  /// **'I tuoi dati sono salvati sul tuo account e restano aggiornati su tutti i dispositivi. Dalle Impostazioni puoi esportare le note e scaricare un backup completo. Per le notifiche usa l\'app Android.'**
  String get onboardingWebSyncBody;

  /// No description provided for @bootErrorTitle.
  ///
  /// In it, this message translates to:
  /// **'Impossibile avviare Taskenda'**
  String get bootErrorTitle;

  /// No description provided for @bootErrorBody.
  ///
  /// In it, this message translates to:
  /// **'Si è verificato un problema durante l\'avvio. Controlla la connessione e riprova.'**
  String get bootErrorBody;

  /// No description provided for @unknownRouteTitle.
  ///
  /// In it, this message translates to:
  /// **'Pagina non trovata'**
  String get unknownRouteTitle;

  /// No description provided for @unknownRouteBody.
  ///
  /// In it, this message translates to:
  /// **'Il contenuto che cercavi non è disponibile.'**
  String get unknownRouteBody;

  /// No description provided for @unknownRouteHome.
  ///
  /// In it, this message translates to:
  /// **'Torna alla home'**
  String get unknownRouteHome;

  /// No description provided for @commonClose.
  ///
  /// In it, this message translates to:
  /// **'Chiudi'**
  String get commonClose;

  /// No description provided for @commonDelete.
  ///
  /// In it, this message translates to:
  /// **'Elimina'**
  String get commonDelete;

  /// No description provided for @commonUndo.
  ///
  /// In it, this message translates to:
  /// **'Annulla'**
  String get commonUndo;

  /// No description provided for @commonHide.
  ///
  /// In it, this message translates to:
  /// **'Nascondi'**
  String get commonHide;

  /// No description provided for @commonOk.
  ///
  /// In it, this message translates to:
  /// **'OK'**
  String get commonOk;

  /// No description provided for @commonDone.
  ///
  /// In it, this message translates to:
  /// **'Fine'**
  String get commonDone;

  /// No description provided for @dateTimePickerAddTime.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi orario'**
  String get dateTimePickerAddTime;

  /// No description provided for @dateTimePickerRemoveTime.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi orario'**
  String get dateTimePickerRemoveTime;

  /// No description provided for @commonPin.
  ///
  /// In it, this message translates to:
  /// **'Fissa'**
  String get commonPin;

  /// No description provided for @commonUnpin.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi pin'**
  String get commonUnpin;

  /// No description provided for @commonArchive.
  ///
  /// In it, this message translates to:
  /// **'Archivia'**
  String get commonArchive;

  /// No description provided for @commonUnarchive.
  ///
  /// In it, this message translates to:
  /// **'Ripristina'**
  String get commonUnarchive;

  /// No description provided for @commonMoveToTrash.
  ///
  /// In it, this message translates to:
  /// **'Sposta nel cestino'**
  String get commonMoveToTrash;

  /// No description provided for @commonTrash.
  ///
  /// In it, this message translates to:
  /// **'Cestino'**
  String get commonTrash;

  /// No description provided for @commonLoading.
  ///
  /// In it, this message translates to:
  /// **'Caricamento…'**
  String get commonLoading;

  /// No description provided for @commonClearSearch.
  ///
  /// In it, this message translates to:
  /// **'Cancella ricerca'**
  String get commonClearSearch;

  /// No description provided for @commonUntitled.
  ///
  /// In it, this message translates to:
  /// **'Senza titolo'**
  String get commonUntitled;

  /// No description provided for @commonBold.
  ///
  /// In it, this message translates to:
  /// **'Grassetto'**
  String get commonBold;

  /// No description provided for @commonItalic.
  ///
  /// In it, this message translates to:
  /// **'Corsivo'**
  String get commonItalic;

  /// No description provided for @commonFont.
  ///
  /// In it, this message translates to:
  /// **'Font'**
  String get commonFont;

  /// No description provided for @commonMoveEarlier.
  ///
  /// In it, this message translates to:
  /// **'Sposta prima'**
  String get commonMoveEarlier;

  /// No description provided for @commonMoveLater.
  ///
  /// In it, this message translates to:
  /// **'Sposta dopo'**
  String get commonMoveLater;

  /// No description provided for @commonRemoveReminder.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi promemoria'**
  String get commonRemoveReminder;

  /// No description provided for @commonSyncError.
  ///
  /// In it, this message translates to:
  /// **'Errore di sincronizzazione. Verifica la connessione e riprova.'**
  String get commonSyncError;

  /// No description provided for @commonLinkOpenFailed.
  ///
  /// In it, this message translates to:
  /// **'Impossibile aprire il link'**
  String get commonLinkOpenFailed;

  /// No description provided for @appLogoLabel.
  ///
  /// In it, this message translates to:
  /// **'Logo Taskenda'**
  String get appLogoLabel;

  /// No description provided for @navNotes.
  ///
  /// In it, this message translates to:
  /// **'Note'**
  String get navNotes;

  /// No description provided for @navTasks.
  ///
  /// In it, this message translates to:
  /// **'Task'**
  String get navTasks;

  /// No description provided for @navCalendar.
  ///
  /// In it, this message translates to:
  /// **'Calendario'**
  String get navCalendar;

  /// No description provided for @navLabels.
  ///
  /// In it, this message translates to:
  /// **'Etichette'**
  String get navLabels;

  /// No description provided for @navArchive.
  ///
  /// In it, this message translates to:
  /// **'Archivio'**
  String get navArchive;

  /// No description provided for @navTrash.
  ///
  /// In it, this message translates to:
  /// **'Cestino'**
  String get navTrash;

  /// No description provided for @navSettings.
  ///
  /// In it, this message translates to:
  /// **'Impostazioni'**
  String get navSettings;

  /// No description provided for @navSignOut.
  ///
  /// In it, this message translates to:
  /// **'Esci'**
  String get navSignOut;

  /// No description provided for @navExpandMenu.
  ///
  /// In it, this message translates to:
  /// **'Espandi menu'**
  String get navExpandMenu;

  /// No description provided for @navCollapseMenu.
  ///
  /// In it, this message translates to:
  /// **'Comprimi menu'**
  String get navCollapseMenu;

  /// No description provided for @navOpenMenu.
  ///
  /// In it, this message translates to:
  /// **'Apri menu'**
  String get navOpenMenu;

  /// No description provided for @syncChangeRejected.
  ///
  /// In it, this message translates to:
  /// **'Una modifica non è stata sincronizzata ed è stata annullata.'**
  String get syncChangeRejected;

  /// No description provided for @syncPendingBanner.
  ///
  /// In it, this message translates to:
  /// **'Modifiche non ancora sincronizzate: verranno inviate appena torni online.'**
  String get syncPendingBanner;

  /// No description provided for @sortTitle.
  ///
  /// In it, this message translates to:
  /// **'Ordina per'**
  String get sortTitle;

  /// No description provided for @sortCreatedDate.
  ///
  /// In it, this message translates to:
  /// **'Data di creazione'**
  String get sortCreatedDate;

  /// No description provided for @sortModifiedDate.
  ///
  /// In it, this message translates to:
  /// **'Data di modifica'**
  String get sortModifiedDate;

  /// No description provided for @sortNewestFirst.
  ///
  /// In it, this message translates to:
  /// **'Più recenti prima'**
  String get sortNewestFirst;

  /// No description provided for @sortOldestFirst.
  ///
  /// In it, this message translates to:
  /// **'Più vecchie prima'**
  String get sortOldestFirst;

  /// No description provided for @homeSearchHint.
  ///
  /// In it, this message translates to:
  /// **'Cerca nelle note...'**
  String get homeSearchHint;

  /// No description provided for @homeSortTooltip.
  ///
  /// In it, this message translates to:
  /// **'Ordina note'**
  String get homeSortTooltip;

  /// No description provided for @homeNewNote.
  ///
  /// In it, this message translates to:
  /// **'Nuova nota'**
  String get homeNewNote;

  /// No description provided for @homeNoResults.
  ///
  /// In it, this message translates to:
  /// **'Nessuna nota trovata'**
  String get homeNoResults;

  /// No description provided for @homeEmpty.
  ///
  /// In it, this message translates to:
  /// **'Ancora nessuna nota'**
  String get homeEmpty;

  /// No description provided for @homeCreateFirst.
  ///
  /// In it, this message translates to:
  /// **'Crea la prima nota'**
  String get homeCreateFirst;

  /// No description provided for @homePinnedSection.
  ///
  /// In it, this message translates to:
  /// **'Fissate'**
  String get homePinnedSection;

  /// No description provided for @homeOthersSection.
  ///
  /// In it, this message translates to:
  /// **'Altre'**
  String get homeOthersSection;

  /// No description provided for @homeFabTask.
  ///
  /// In it, this message translates to:
  /// **'Task'**
  String get homeFabTask;

  /// No description provided for @homeFabChecklist.
  ///
  /// In it, this message translates to:
  /// **'Lista'**
  String get homeFabChecklist;

  /// No description provided for @homeFabNote.
  ///
  /// In it, this message translates to:
  /// **'Nota'**
  String get homeFabNote;

  /// No description provided for @homeFabAudio.
  ///
  /// In it, this message translates to:
  /// **'Audio'**
  String get homeFabAudio;

  /// No description provided for @homeFabTemplate.
  ///
  /// In it, this message translates to:
  /// **'Modello'**
  String get homeFabTemplate;

  /// No description provided for @homeFabCloseMenu.
  ///
  /// In it, this message translates to:
  /// **'Chiudi menu azioni rapide'**
  String get homeFabCloseMenu;

  /// No description provided for @homeFabOpenMenu.
  ///
  /// In it, this message translates to:
  /// **'Nuova azione rapida'**
  String get homeFabOpenMenu;

  /// No description provided for @homeFabCloseTooltip.
  ///
  /// In it, this message translates to:
  /// **'Chiudi'**
  String get homeFabCloseTooltip;

  /// No description provided for @homeFabOpenTooltip.
  ///
  /// In it, this message translates to:
  /// **'Nuovo'**
  String get homeFabOpenTooltip;

  /// No description provided for @noteArchived.
  ///
  /// In it, this message translates to:
  /// **'Nota archiviata'**
  String get noteArchived;

  /// No description provided for @noteUnarchived.
  ///
  /// In it, this message translates to:
  /// **'Nota rimossa dall\'archivio'**
  String get noteUnarchived;

  /// No description provided for @noteTrashed.
  ///
  /// In it, this message translates to:
  /// **'Nota spostata nel cestino'**
  String get noteTrashed;

  /// No description provided for @noteOpenHint.
  ///
  /// In it, this message translates to:
  /// **'Apri nota'**
  String get noteOpenHint;

  /// No description provided for @noteReminderSetLabel.
  ///
  /// In it, this message translates to:
  /// **'Promemoria impostato'**
  String get noteReminderSetLabel;

  /// No description provided for @taskPinnedLabel.
  ///
  /// In it, this message translates to:
  /// **'Task fissato'**
  String get taskPinnedLabel;

  /// No description provided for @noteChecklistMore.
  ///
  /// In it, this message translates to:
  /// **'+{count} altri'**
  String noteChecklistMore(int count);

  /// No description provided for @editorUndo.
  ///
  /// In it, this message translates to:
  /// **'Annulla'**
  String get editorUndo;

  /// No description provided for @editorRedo.
  ///
  /// In it, this message translates to:
  /// **'Ripeti'**
  String get editorRedo;

  /// No description provided for @editorFormatHeading.
  ///
  /// In it, this message translates to:
  /// **'Titoletto'**
  String get editorFormatHeading;

  /// No description provided for @editorFormatBulleted.
  ///
  /// In it, this message translates to:
  /// **'Elenco puntato'**
  String get editorFormatBulleted;

  /// No description provided for @editorFormatNumbered.
  ///
  /// In it, this message translates to:
  /// **'Elenco numerato'**
  String get editorFormatNumbered;

  /// No description provided for @editorFormatCheckbox.
  ///
  /// In it, this message translates to:
  /// **'Casella di spunta'**
  String get editorFormatCheckbox;

  /// No description provided for @editorInsertLink.
  ///
  /// In it, this message translates to:
  /// **'Inserisci link'**
  String get editorInsertLink;

  /// No description provided for @editorOpenLink.
  ///
  /// In it, this message translates to:
  /// **'Apri link'**
  String get editorOpenLink;

  /// No description provided for @editorShare.
  ///
  /// In it, this message translates to:
  /// **'Condividi'**
  String get editorShare;

  /// No description provided for @editorBackgroundColor.
  ///
  /// In it, this message translates to:
  /// **'Colore sfondo'**
  String get editorBackgroundColor;

  /// No description provided for @editorEditStyle.
  ///
  /// In it, this message translates to:
  /// **'Modifica stile'**
  String get editorEditStyle;

  /// No description provided for @editorReminder.
  ///
  /// In it, this message translates to:
  /// **'Promemoria'**
  String get editorReminder;

  /// No description provided for @editorLinkNote.
  ///
  /// In it, this message translates to:
  /// **'Collega nota'**
  String get editorLinkNote;

  /// No description provided for @editorRecordAudio.
  ///
  /// In it, this message translates to:
  /// **'Registra audio'**
  String get editorRecordAudio;

  /// No description provided for @editorAddItem.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi elemento'**
  String get editorAddItem;

  /// No description provided for @editorDeleteNote.
  ///
  /// In it, this message translates to:
  /// **'Elimina nota'**
  String get editorDeleteNote;

  /// No description provided for @editorDeleteConfirm.
  ///
  /// In it, this message translates to:
  /// **'Vuoi spostare questa nota nel cestino?'**
  String get editorDeleteConfirm;

  /// No description provided for @editorTitleHint.
  ///
  /// In it, this message translates to:
  /// **'Titolo'**
  String get editorTitleHint;

  /// No description provided for @editorContentHint.
  ///
  /// In it, this message translates to:
  /// **'Nota'**
  String get editorContentHint;

  /// No description provided for @editorItemHint.
  ///
  /// In it, this message translates to:
  /// **'Elemento...'**
  String get editorItemHint;

  /// No description provided for @editorChooseBackground.
  ///
  /// In it, this message translates to:
  /// **'Scegli colore sfondo'**
  String get editorChooseBackground;

  /// No description provided for @editorReminderFailed.
  ///
  /// In it, this message translates to:
  /// **'Impossibile pianificare il promemoria.'**
  String get editorReminderFailed;

  /// No description provided for @editorReminderNotificationTitle.
  ///
  /// In it, this message translates to:
  /// **'Promemoria nota'**
  String get editorReminderNotificationTitle;

  /// No description provided for @editorReminderNotificationBody.
  ///
  /// In it, this message translates to:
  /// **'Hai un promemoria per questa nota'**
  String get editorReminderNotificationBody;

  /// No description provided for @editorAudioSection.
  ///
  /// In it, this message translates to:
  /// **'Audio'**
  String get editorAudioSection;

  /// No description provided for @editorLinkedNotes.
  ///
  /// In it, this message translates to:
  /// **'Note collegate'**
  String get editorLinkedNotes;

  /// No description provided for @editorRecordingError.
  ///
  /// In it, this message translates to:
  /// **'Impossibile registrare l\'audio. Controlla il permesso del microfono.'**
  String get editorRecordingError;

  /// No description provided for @editorStopAndAttach.
  ///
  /// In it, this message translates to:
  /// **'Ferma e allega'**
  String get editorStopAndAttach;

  /// No description provided for @editorLinkText.
  ///
  /// In it, this message translates to:
  /// **'Testo (facoltativo)'**
  String get editorLinkText;

  /// No description provided for @editorLinkAddress.
  ///
  /// In it, this message translates to:
  /// **'Indirizzo'**
  String get editorLinkAddress;

  /// No description provided for @editorLinkInvalid.
  ///
  /// In it, this message translates to:
  /// **'Inserisci un indirizzo valido'**
  String get editorLinkInvalid;

  /// No description provided for @editorLinkInsert.
  ///
  /// In it, this message translates to:
  /// **'Inserisci'**
  String get editorLinkInsert;

  /// No description provided for @editorSearchNoteHint.
  ///
  /// In it, this message translates to:
  /// **'Cerca nota...'**
  String get editorSearchNoteHint;

  /// No description provided for @editorUntitledNote.
  ///
  /// In it, this message translates to:
  /// **'Nota senza titolo'**
  String get editorUntitledNote;

  /// No description provided for @styleTitle.
  ///
  /// In it, this message translates to:
  /// **'Stile testo'**
  String get styleTitle;

  /// No description provided for @styleSectionTitle.
  ///
  /// In it, this message translates to:
  /// **'Titolo'**
  String get styleSectionTitle;

  /// No description provided for @styleSectionBody.
  ///
  /// In it, this message translates to:
  /// **'Corpo'**
  String get styleSectionBody;

  /// No description provided for @styleSize.
  ///
  /// In it, this message translates to:
  /// **'Dimensione: {size}pt'**
  String styleSize(String size);

  /// No description provided for @styleStrikethrough.
  ///
  /// In it, this message translates to:
  /// **'Sbarrato'**
  String get styleStrikethrough;

  /// No description provided for @styleTextColor.
  ///
  /// In it, this message translates to:
  /// **'Colore testo'**
  String get styleTextColor;

  /// No description provided for @styleTitleColor.
  ///
  /// In it, this message translates to:
  /// **'Colore titolo'**
  String get styleTitleColor;

  /// No description provided for @styleResetTitle.
  ///
  /// In it, this message translates to:
  /// **'Ripristina stile titolo'**
  String get styleResetTitle;

  /// No description provided for @templateChoose.
  ///
  /// In it, this message translates to:
  /// **'Scegli un modello'**
  String get templateChoose;

  /// No description provided for @templateSectionNotes.
  ///
  /// In it, this message translates to:
  /// **'Note'**
  String get templateSectionNotes;

  /// No description provided for @templateSectionChecklists.
  ///
  /// In it, this message translates to:
  /// **'Checklist'**
  String get templateSectionChecklists;

  /// No description provided for @templateMeetingName.
  ///
  /// In it, this message translates to:
  /// **'Note riunione'**
  String get templateMeetingName;

  /// No description provided for @templateMeetingDescription.
  ///
  /// In it, this message translates to:
  /// **'Struttura per prendere appunti durante una riunione'**
  String get templateMeetingDescription;

  /// No description provided for @templateMeetingContent.
  ///
  /// In it, this message translates to:
  /// **'## Riunione del [DATA]\n\n**Partecipanti:**\n- \n\n**Ordine del giorno:**\n1. \n\n**Punti discussi:**\n\n**Decisioni prese:**\n\n**Azioni da fare:**\n- \n\n**Prossima riunione:** '**
  String get templateMeetingContent;

  /// No description provided for @templateJournalName.
  ///
  /// In it, this message translates to:
  /// **'Diario giornaliero'**
  String get templateJournalName;

  /// No description provided for @templateJournalDescription.
  ///
  /// In it, this message translates to:
  /// **'Traccia i tuoi pensieri e obiettivi del giorno'**
  String get templateJournalDescription;

  /// No description provided for @templateJournalContent.
  ///
  /// In it, this message translates to:
  /// **'## [DATA]\n\n**Come mi sento oggi:**\n\n**Tre cose per cui sono grato:**\n1. \n2. \n3. \n\n**Obiettivi di oggi:**\n\n**Riflessioni della giornata:**\n'**
  String get templateJournalContent;

  /// No description provided for @templateProjectName.
  ///
  /// In it, this message translates to:
  /// **'Piano di progetto'**
  String get templateProjectName;

  /// No description provided for @templateProjectDescription.
  ///
  /// In it, this message translates to:
  /// **'Organizza obiettivi, milestones e risorse di un progetto'**
  String get templateProjectDescription;

  /// No description provided for @templateProjectContent.
  ///
  /// In it, this message translates to:
  /// **'## Progetto: [NOME]\n\n**Obiettivo:**\n\n**Scadenza:**\n\n**Milestones:**\n- [ ] \n- [ ] \n\n**Risorse necessarie:**\n\n**Note:**\n'**
  String get templateProjectContent;

  /// No description provided for @templateShoppingName.
  ///
  /// In it, this message translates to:
  /// **'Lista spesa'**
  String get templateShoppingName;

  /// No description provided for @templateShoppingDescription.
  ///
  /// In it, this message translates to:
  /// **'Lista della spesa con caselle di controllo'**
  String get templateShoppingDescription;

  /// No description provided for @templateShoppingItems.
  ///
  /// In it, this message translates to:
  /// **'Frutta e verdura\nLatte\nPane\nUova'**
  String get templateShoppingItems;

  /// No description provided for @templateTravelName.
  ///
  /// In it, this message translates to:
  /// **'Lista viaggio'**
  String get templateTravelName;

  /// No description provided for @templateTravelDescription.
  ///
  /// In it, this message translates to:
  /// **'Non dimenticare nulla per il tuo viaggio'**
  String get templateTravelDescription;

  /// No description provided for @templateTravelItems.
  ///
  /// In it, this message translates to:
  /// **'Passaporto / Documenti\nCaricabatterie\nVestiti\nProdotti da toilette\nMedicinali\nContanti / Carte'**
  String get templateTravelItems;

  /// No description provided for @templateIdeasName.
  ///
  /// In it, this message translates to:
  /// **'Brainstorming idee'**
  String get templateIdeasName;

  /// No description provided for @templateIdeasDescription.
  ///
  /// In it, this message translates to:
  /// **'Spazio libero per raccogliere idee'**
  String get templateIdeasDescription;

  /// No description provided for @templateIdeasContent.
  ///
  /// In it, this message translates to:
  /// **'## Idea: [TITOLO]\n\n**Descrizione:**\n\n**Pro:**\n- \n\n**Contro:**\n- \n\n**Prossimi passi:**\n'**
  String get templateIdeasContent;

  /// No description provided for @commonEdit.
  ///
  /// In it, this message translates to:
  /// **'Modifica'**
  String get commonEdit;

  /// No description provided for @commonShare.
  ///
  /// In it, this message translates to:
  /// **'Condividi'**
  String get commonShare;

  /// No description provided for @commonReminderScheduled.
  ///
  /// In it, this message translates to:
  /// **'Promemoria: {date}'**
  String commonReminderScheduled(String date);

  /// No description provided for @commonReminderRemoved.
  ///
  /// In it, this message translates to:
  /// **'Promemoria rimosso'**
  String get commonReminderRemoved;

  /// No description provided for @commonLastModified.
  ///
  /// In it, this message translates to:
  /// **'Ultima modifica: {date}'**
  String commonLastModified(String date);

  /// No description provided for @commonLastModifiedBy.
  ///
  /// In it, this message translates to:
  /// **'Ultima modifica di {name}: {date}'**
  String commonLastModifiedBy(String name, String date);

  /// No description provided for @tasksSearchHint.
  ///
  /// In it, this message translates to:
  /// **'Cerca tra i task...'**
  String get tasksSearchHint;

  /// No description provided for @tasksSortTooltip.
  ///
  /// In it, this message translates to:
  /// **'Ordina task'**
  String get tasksSortTooltip;

  /// No description provided for @tasksNewTask.
  ///
  /// In it, this message translates to:
  /// **'Nuovo task'**
  String get tasksNewTask;

  /// No description provided for @tasksNewTaskHint.
  ///
  /// In it, this message translates to:
  /// **'Cosa devi fare?'**
  String get tasksNewTaskHint;

  /// No description provided for @tasksNewList.
  ///
  /// In it, this message translates to:
  /// **'Nuovo elenco'**
  String get tasksNewList;

  /// No description provided for @tasksListNameHint.
  ///
  /// In it, this message translates to:
  /// **'Nome elenco'**
  String get tasksListNameHint;

  /// No description provided for @tasksCreate.
  ///
  /// In it, this message translates to:
  /// **'Crea'**
  String get tasksCreate;

  /// No description provided for @tasksDeleteList.
  ///
  /// In it, this message translates to:
  /// **'Elimina elenco'**
  String get tasksDeleteList;

  /// No description provided for @tasksDeleteListConfirm.
  ///
  /// In it, this message translates to:
  /// **'Vuoi davvero eliminare l\'elenco \"{name}\"?'**
  String tasksDeleteListConfirm(String name);

  /// No description provided for @tasksTabAll.
  ///
  /// In it, this message translates to:
  /// **'Tutte'**
  String get tasksTabAll;

  /// No description provided for @tasksTabStarred.
  ///
  /// In it, this message translates to:
  /// **'Speciali'**
  String get tasksTabStarred;

  /// No description provided for @tasksEmpty.
  ///
  /// In it, this message translates to:
  /// **'Nessun task trovato'**
  String get tasksEmpty;

  /// No description provided for @tasksCompletedSection.
  ///
  /// In it, this message translates to:
  /// **'Completati'**
  String get tasksCompletedSection;

  /// No description provided for @tasksComplete.
  ///
  /// In it, this message translates to:
  /// **'Completa'**
  String get tasksComplete;

  /// No description provided for @tasksReopen.
  ///
  /// In it, this message translates to:
  /// **'Riapri'**
  String get tasksReopen;

  /// No description provided for @tasksCompleted.
  ///
  /// In it, this message translates to:
  /// **'Task completato'**
  String get tasksCompleted;

  /// No description provided for @tasksReopened.
  ///
  /// In it, this message translates to:
  /// **'Task riaperto'**
  String get tasksReopened;

  /// No description provided for @tasksTrashed.
  ///
  /// In it, this message translates to:
  /// **'Task spostato nel cestino'**
  String get tasksTrashed;

  /// No description provided for @tasksUnarchived.
  ///
  /// In it, this message translates to:
  /// **'Task rimosso dall\'archivio'**
  String get tasksUnarchived;

  /// No description provided for @tasksAddStar.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi agli speciali'**
  String get tasksAddStar;

  /// No description provided for @tasksRemoveStar.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi dagli speciali'**
  String get tasksRemoveStar;

  /// No description provided for @tasksMoveToList.
  ///
  /// In it, this message translates to:
  /// **'Sposta in elenco'**
  String get tasksMoveToList;

  /// No description provided for @tasksDeleteTask.
  ///
  /// In it, this message translates to:
  /// **'Elimina task'**
  String get tasksDeleteTask;

  /// No description provided for @tasksDeleteTaskNamedConfirm.
  ///
  /// In it, this message translates to:
  /// **'Vuoi spostare \"{title}\" nel cestino?'**
  String tasksDeleteTaskNamedConfirm(String title);

  /// No description provided for @tasksDeleteTaskConfirm.
  ///
  /// In it, this message translates to:
  /// **'Vuoi spostare questo task nel cestino?'**
  String get tasksDeleteTaskConfirm;

  /// No description provided for @tasksDeleteRecurringTitle.
  ///
  /// In it, this message translates to:
  /// **'Elimina task ricorrente'**
  String get tasksDeleteRecurringTitle;

  /// No description provided for @tasksEditRecurringTitle.
  ///
  /// In it, this message translates to:
  /// **'Modifica task ricorrente'**
  String get tasksEditRecurringTitle;

  /// No description provided for @tasksRecurringThisOccurrence.
  ///
  /// In it, this message translates to:
  /// **'Solo questo task'**
  String get tasksRecurringThisOccurrence;

  /// No description provided for @tasksRecurringAllOccurrences.
  ///
  /// In it, this message translates to:
  /// **'Questo e tutti i successivi'**
  String get tasksRecurringAllOccurrences;

  /// No description provided for @tasksOccurrenceDeleted.
  ///
  /// In it, this message translates to:
  /// **'Task eliminato, passato alla prossima ripetizione'**
  String get tasksOccurrenceDeleted;

  /// No description provided for @tasksMoveToListTitle.
  ///
  /// In it, this message translates to:
  /// **'Sposta in un elenco'**
  String get tasksMoveToListTitle;

  /// No description provided for @tasksAddDetails.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi dettagli'**
  String get tasksAddDetails;

  /// No description provided for @tasksRemoveDueDate.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi data'**
  String get tasksRemoveDueDate;

  /// No description provided for @tasksNoList.
  ///
  /// In it, this message translates to:
  /// **'Nessun elenco'**
  String get tasksNoList;

  /// No description provided for @tasksUnknownList.
  ///
  /// In it, this message translates to:
  /// **'Sconosciuto'**
  String get tasksUnknownList;

  /// No description provided for @taskEditorTitle.
  ///
  /// In it, this message translates to:
  /// **'Task'**
  String get taskEditorTitle;

  /// No description provided for @taskEditorUndo.
  ///
  /// In it, this message translates to:
  /// **'Annulla (Ctrl+Z)'**
  String get taskEditorUndo;

  /// No description provided for @taskEditorRedo.
  ///
  /// In it, this message translates to:
  /// **'Ripeti (Ctrl+Y)'**
  String get taskEditorRedo;

  /// No description provided for @taskEditorUnpin.
  ///
  /// In it, this message translates to:
  /// **'Sposta in alto'**
  String get taskEditorUnpin;

  /// No description provided for @taskEditorPin.
  ///
  /// In it, this message translates to:
  /// **'Fissa in alto'**
  String get taskEditorPin;

  /// No description provided for @taskEditorDueDate.
  ///
  /// In it, this message translates to:
  /// **'Imposta data e ora'**
  String get taskEditorDueDate;

  /// No description provided for @taskEditorRecurrence.
  ///
  /// In it, this message translates to:
  /// **'Imposta ripetizione'**
  String get taskEditorRecurrence;

  /// No description provided for @taskEditorRecurrenceTitle.
  ///
  /// In it, this message translates to:
  /// **'Ripetizione'**
  String get taskEditorRecurrenceTitle;

  /// No description provided for @taskEditorTitleHint.
  ///
  /// In it, this message translates to:
  /// **'Titolo task'**
  String get taskEditorTitleHint;

  /// No description provided for @taskEditorDescriptionHint.
  ///
  /// In it, this message translates to:
  /// **'Descrizione...'**
  String get taskEditorDescriptionHint;

  /// No description provided for @taskEditorSubtasks.
  ///
  /// In it, this message translates to:
  /// **'Sottoattività ({completed}/{total})'**
  String taskEditorSubtasks(int completed, int total);

  /// No description provided for @taskEditorAddSubtaskHint.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi sottoattività...'**
  String get taskEditorAddSubtaskHint;

  /// No description provided for @taskEditorReminderNotificationTitle.
  ///
  /// In it, this message translates to:
  /// **'Promemoria task'**
  String get taskEditorReminderNotificationTitle;

  /// No description provided for @taskEditorReminderNotificationBody.
  ///
  /// In it, this message translates to:
  /// **'Hai un promemoria per questo task'**
  String get taskEditorReminderNotificationBody;

  /// No description provided for @recurrenceNone.
  ///
  /// In it, this message translates to:
  /// **'Nessuna'**
  String get recurrenceNone;

  /// No description provided for @recurrenceDaily.
  ///
  /// In it, this message translates to:
  /// **'Giornaliero'**
  String get recurrenceDaily;

  /// No description provided for @recurrenceWeekly.
  ///
  /// In it, this message translates to:
  /// **'Settimanale'**
  String get recurrenceWeekly;

  /// No description provided for @recurrenceMonthly.
  ///
  /// In it, this message translates to:
  /// **'Mensile'**
  String get recurrenceMonthly;

  /// No description provided for @recurrenceYearly.
  ///
  /// In it, this message translates to:
  /// **'Annuale'**
  String get recurrenceYearly;

  /// No description provided for @commonSave.
  ///
  /// In it, this message translates to:
  /// **'Salva'**
  String get commonSave;

  /// No description provided for @commonRestore.
  ///
  /// In it, this message translates to:
  /// **'Ripristina'**
  String get commonRestore;

  /// No description provided for @commonUntitledParens.
  ///
  /// In it, this message translates to:
  /// **'(senza titolo)'**
  String get commonUntitledParens;

  /// No description provided for @commonTabNotes.
  ///
  /// In it, this message translates to:
  /// **'Note'**
  String get commonTabNotes;

  /// No description provided for @commonTabTasks.
  ///
  /// In it, this message translates to:
  /// **'Task'**
  String get commonTabTasks;

  /// No description provided for @commonTabEvents.
  ///
  /// In it, this message translates to:
  /// **'Eventi'**
  String get commonTabEvents;

  /// No description provided for @commonToday.
  ///
  /// In it, this message translates to:
  /// **'Oggi'**
  String get commonToday;

  /// No description provided for @commonTomorrow.
  ///
  /// In it, this message translates to:
  /// **'Domani'**
  String get commonTomorrow;

  /// No description provided for @commonYesterday.
  ///
  /// In it, this message translates to:
  /// **'Ieri'**
  String get commonYesterday;

  /// No description provided for @tasksNoDateSection.
  ///
  /// In it, this message translates to:
  /// **'Senza data'**
  String get tasksNoDateSection;

  /// No description provided for @tasksNotificationTimeLabel.
  ///
  /// In it, this message translates to:
  /// **'Orario notifica'**
  String get tasksNotificationTimeLabel;

  /// No description provided for @tasksRecurringLabel.
  ///
  /// In it, this message translates to:
  /// **'Task ricorrente'**
  String get tasksRecurringLabel;

  /// No description provided for @calendarSearchHint.
  ///
  /// In it, this message translates to:
  /// **'Cerca eventi...'**
  String get calendarSearchHint;

  /// No description provided for @calendarChangeView.
  ///
  /// In it, this message translates to:
  /// **'Cambia visualizzazione'**
  String get calendarChangeView;

  /// No description provided for @calendarViewDay.
  ///
  /// In it, this message translates to:
  /// **'Giorno'**
  String get calendarViewDay;

  /// No description provided for @calendarViewWeek.
  ///
  /// In it, this message translates to:
  /// **'Settimana'**
  String get calendarViewWeek;

  /// No description provided for @calendarViewMonth.
  ///
  /// In it, this message translates to:
  /// **'Mese'**
  String get calendarViewMonth;

  /// No description provided for @calendarViewYear.
  ///
  /// In it, this message translates to:
  /// **'Anno'**
  String get calendarViewYear;

  /// No description provided for @calendarViewSchedule.
  ///
  /// In it, this message translates to:
  /// **'Programma'**
  String get calendarViewSchedule;

  /// No description provided for @calendarViewSevenDays.
  ///
  /// In it, this message translates to:
  /// **'7 giorni'**
  String get calendarViewSevenDays;

  /// No description provided for @calendarPreviousDay.
  ///
  /// In it, this message translates to:
  /// **'Giorno precedente'**
  String get calendarPreviousDay;

  /// No description provided for @calendarNextDay.
  ///
  /// In it, this message translates to:
  /// **'Giorno successivo'**
  String get calendarNextDay;

  /// No description provided for @calendarPreviousMonth.
  ///
  /// In it, this message translates to:
  /// **'Mese precedente'**
  String get calendarPreviousMonth;

  /// No description provided for @calendarNextMonth.
  ///
  /// In it, this message translates to:
  /// **'Mese successivo'**
  String get calendarNextMonth;

  /// No description provided for @calendarPreviousYear.
  ///
  /// In it, this message translates to:
  /// **'Anno precedente'**
  String get calendarPreviousYear;

  /// No description provided for @calendarNextYear.
  ///
  /// In it, this message translates to:
  /// **'Anno successivo'**
  String get calendarNextYear;

  /// No description provided for @calendarNoEventsDay.
  ///
  /// In it, this message translates to:
  /// **'Nessun evento per questo giorno'**
  String get calendarNoEventsDay;

  /// No description provided for @calendarNoEventsScheduled.
  ///
  /// In it, this message translates to:
  /// **'Nessun evento in programma'**
  String get calendarNoEventsScheduled;

  /// No description provided for @calendarNoEventsFound.
  ///
  /// In it, this message translates to:
  /// **'Nessun evento trovato'**
  String get calendarNoEventsFound;

  /// No description provided for @calendarAdd.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi'**
  String get calendarAdd;

  /// No description provided for @calendarAllDay.
  ///
  /// In it, this message translates to:
  /// **'Tutto il giorno'**
  String get calendarAllDay;

  /// No description provided for @calendarShowTasks.
  ///
  /// In it, this message translates to:
  /// **'Mostra i task'**
  String get calendarShowTasks;

  /// No description provided for @calendarHideTasks.
  ///
  /// In it, this message translates to:
  /// **'Nascondi i task'**
  String get calendarHideTasks;

  /// No description provided for @calendarAlerts.
  ///
  /// In it, this message translates to:
  /// **'Avvisi'**
  String get calendarAlerts;

  /// No description provided for @calendarAlertDayBefore.
  ///
  /// In it, this message translates to:
  /// **'Il giorno prima'**
  String get calendarAlertDayBefore;

  /// No description provided for @calendarAlertSameDay.
  ///
  /// In it, this message translates to:
  /// **'Il giorno stesso'**
  String get calendarAlertSameDay;

  /// No description provided for @holidayNewYear.
  ///
  /// In it, this message translates to:
  /// **'Capodanno'**
  String get holidayNewYear;

  /// No description provided for @holidayEpiphany.
  ///
  /// In it, this message translates to:
  /// **'Epifania'**
  String get holidayEpiphany;

  /// No description provided for @holidayValentinesDay.
  ///
  /// In it, this message translates to:
  /// **'San Valentino'**
  String get holidayValentinesDay;

  /// No description provided for @holidayWomensDay.
  ///
  /// In it, this message translates to:
  /// **'Festa della donna'**
  String get holidayWomensDay;

  /// No description provided for @holidayFathersDay.
  ///
  /// In it, this message translates to:
  /// **'Festa del papà'**
  String get holidayFathersDay;

  /// No description provided for @holidayEaster.
  ///
  /// In it, this message translates to:
  /// **'Pasqua'**
  String get holidayEaster;

  /// No description provided for @holidayEasterMonday.
  ///
  /// In it, this message translates to:
  /// **'Lunedì dell\'Angelo'**
  String get holidayEasterMonday;

  /// No description provided for @holidayLiberationDay.
  ///
  /// In it, this message translates to:
  /// **'Festa della Liberazione'**
  String get holidayLiberationDay;

  /// No description provided for @holidayLabourDay.
  ///
  /// In it, this message translates to:
  /// **'Festa del Lavoro'**
  String get holidayLabourDay;

  /// No description provided for @holidayMothersDay.
  ///
  /// In it, this message translates to:
  /// **'Festa della mamma'**
  String get holidayMothersDay;

  /// No description provided for @holidayRepublicDay.
  ///
  /// In it, this message translates to:
  /// **'Festa della Repubblica'**
  String get holidayRepublicDay;

  /// No description provided for @holidayAssumption.
  ///
  /// In it, this message translates to:
  /// **'Ferragosto'**
  String get holidayAssumption;

  /// No description provided for @holidayStFrancis.
  ///
  /// In it, this message translates to:
  /// **'San Francesco d\'Assisi'**
  String get holidayStFrancis;

  /// No description provided for @holidayHalloween.
  ///
  /// In it, this message translates to:
  /// **'Halloween'**
  String get holidayHalloween;

  /// No description provided for @holidayAllSaints.
  ///
  /// In it, this message translates to:
  /// **'Ognissanti'**
  String get holidayAllSaints;

  /// No description provided for @holidayImmaculateConception.
  ///
  /// In it, this message translates to:
  /// **'Immacolata Concezione'**
  String get holidayImmaculateConception;

  /// No description provided for @holidayChristmas.
  ///
  /// In it, this message translates to:
  /// **'Natale'**
  String get holidayChristmas;

  /// No description provided for @holidayStStephen.
  ///
  /// In it, this message translates to:
  /// **'Santo Stefano'**
  String get holidayStStephen;

  /// No description provided for @calendarHolidayPublic.
  ///
  /// In it, this message translates to:
  /// **'Festività nazionale'**
  String get calendarHolidayPublic;

  /// No description provided for @calendarHolidayObservance.
  ///
  /// In it, this message translates to:
  /// **'Ricorrenza'**
  String get calendarHolidayObservance;

  /// No description provided for @settingsCalendarSection.
  ///
  /// In it, this message translates to:
  /// **'Calendario'**
  String get settingsCalendarSection;

  /// No description provided for @settingsShowHolidays.
  ///
  /// In it, this message translates to:
  /// **'Festività nazionali'**
  String get settingsShowHolidays;

  /// No description provided for @settingsShowHolidaysSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Capodanno, Pasqua, 25 aprile, Natale e le altre festività italiane'**
  String get settingsShowHolidaysSubtitle;

  /// No description provided for @settingsShowObservances.
  ///
  /// In it, this message translates to:
  /// **'Ricorrenze'**
  String get settingsShowObservances;

  /// No description provided for @settingsShowObservancesSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Festa della mamma, Festa del papà, San Valentino, Festa della donna, Halloween'**
  String get settingsShowObservancesSubtitle;

  /// No description provided for @calendarAlert.
  ///
  /// In it, this message translates to:
  /// **'Avviso'**
  String get calendarAlert;

  /// No description provided for @eventAlertNone.
  ///
  /// In it, this message translates to:
  /// **'Nessun avviso'**
  String get eventAlertNone;

  /// No description provided for @eventAlertAtStart.
  ///
  /// In it, this message translates to:
  /// **'All\'inizio'**
  String get eventAlertAtStart;

  /// No description provided for @eventAlertMinutesBefore.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{1 minuto prima} other{{count} minuti prima}}'**
  String eventAlertMinutesBefore(int count);

  /// No description provided for @eventAlertHoursBefore.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{1 ora prima} other{{count} ore prima}}'**
  String eventAlertHoursBefore(int count);

  /// No description provided for @eventAlertDaysBefore.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{1 giorno prima} other{{count} giorni prima}}'**
  String eventAlertDaysBefore(int count);

  /// No description provided for @eventTemplatesTitle.
  ///
  /// In it, this message translates to:
  /// **'Template eventi'**
  String get eventTemplatesTitle;

  /// No description provided for @eventTemplatesSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Eventi pronti da usare nel calendario: partita, pranzo, cena…'**
  String get eventTemplatesSubtitle;

  /// No description provided for @eventTemplatesEmpty.
  ///
  /// In it, this message translates to:
  /// **'Nessun template. Tocca + per crearne uno.'**
  String get eventTemplatesEmpty;

  /// No description provided for @eventTemplatesAdd.
  ///
  /// In it, this message translates to:
  /// **'Nuovo template'**
  String get eventTemplatesAdd;

  /// No description provided for @eventTemplatesEdit.
  ///
  /// In it, this message translates to:
  /// **'Modifica template'**
  String get eventTemplatesEdit;

  /// No description provided for @eventTemplatesDeleted.
  ///
  /// In it, this message translates to:
  /// **'Template eliminato'**
  String get eventTemplatesDeleted;

  /// No description provided for @eventTemplatesReset.
  ///
  /// In it, this message translates to:
  /// **'Ripristina predefiniti'**
  String get eventTemplatesReset;

  /// No description provided for @eventTemplatesResetConfirm.
  ///
  /// In it, this message translates to:
  /// **'I template tornano a quelli predefiniti: quelli creati o modificati andranno persi.'**
  String get eventTemplatesResetConfirm;

  /// No description provided for @eventTemplateName.
  ///
  /// In it, this message translates to:
  /// **'Nome'**
  String get eventTemplateName;

  /// No description provided for @eventTemplateNameHint.
  ///
  /// In it, this message translates to:
  /// **'Es. Cena'**
  String get eventTemplateNameHint;

  /// No description provided for @eventTemplateEmoji.
  ///
  /// In it, this message translates to:
  /// **'Emoji'**
  String get eventTemplateEmoji;

  /// No description provided for @eventTemplateStartTime.
  ///
  /// In it, this message translates to:
  /// **'Ora di inizio'**
  String get eventTemplateStartTime;

  /// No description provided for @eventTemplateStartTimeNone.
  ///
  /// In it, this message translates to:
  /// **'Quella scelta nel calendario'**
  String get eventTemplateStartTimeNone;

  /// No description provided for @eventTemplateStartTimeClear.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi ora di inizio'**
  String get eventTemplateStartTimeClear;

  /// No description provided for @eventTemplateDuration.
  ///
  /// In it, this message translates to:
  /// **'Durata'**
  String get eventTemplateDuration;

  /// No description provided for @eventTemplateDurationNone.
  ///
  /// In it, this message translates to:
  /// **'Nessuna fine'**
  String get eventTemplateDurationNone;

  /// No description provided for @eventTemplateDurationMinutes.
  ///
  /// In it, this message translates to:
  /// **'{count} min'**
  String eventTemplateDurationMinutes(int count);

  /// No description provided for @eventTemplateDurationHours.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{1 ora} other{{count} ore}}'**
  String eventTemplateDurationHours(int count);

  /// No description provided for @eventTemplateDurationHoursMinutes.
  ///
  /// In it, this message translates to:
  /// **'{hours} h {minutes} min'**
  String eventTemplateDurationHoursMinutes(int hours, int minutes);

  /// No description provided for @eventTemplateLocation.
  ///
  /// In it, this message translates to:
  /// **'Luogo'**
  String get eventTemplateLocation;

  /// No description provided for @eventTemplateMatch.
  ///
  /// In it, this message translates to:
  /// **'Partita'**
  String get eventTemplateMatch;

  /// No description provided for @eventTemplateLunch.
  ///
  /// In it, this message translates to:
  /// **'Pranzo'**
  String get eventTemplateLunch;

  /// No description provided for @eventTemplateDinner.
  ///
  /// In it, this message translates to:
  /// **'Cena'**
  String get eventTemplateDinner;

  /// No description provided for @eventTemplateMeeting.
  ///
  /// In it, this message translates to:
  /// **'Riunione'**
  String get eventTemplateMeeting;

  /// No description provided for @eventTemplateParty.
  ///
  /// In it, this message translates to:
  /// **'Festa'**
  String get eventTemplateParty;

  /// No description provided for @eventTemplateCard.
  ///
  /// In it, this message translates to:
  /// **'Card nel calendario'**
  String get eventTemplateCard;

  /// No description provided for @eventTemplateBackground.
  ///
  /// In it, this message translates to:
  /// **'Sfondo'**
  String get eventTemplateBackground;

  /// No description provided for @eventTexture.
  ///
  /// In it, this message translates to:
  /// **'Texture'**
  String get eventTexture;

  /// No description provided for @eventTextureAuto.
  ///
  /// In it, this message translates to:
  /// **'Automatica'**
  String get eventTextureAuto;

  /// No description provided for @eventTextureAutoHint.
  ///
  /// In it, this message translates to:
  /// **'Automatica: righe se l\'evento è tutto il giorno, puntini se ha un orario.'**
  String get eventTextureAutoHint;

  /// No description provided for @eventTextureNone.
  ///
  /// In it, this message translates to:
  /// **'Nessuna'**
  String get eventTextureNone;

  /// No description provided for @eventTextureStripes.
  ///
  /// In it, this message translates to:
  /// **'Righe'**
  String get eventTextureStripes;

  /// No description provided for @eventTextureDots.
  ///
  /// In it, this message translates to:
  /// **'Puntini'**
  String get eventTextureDots;

  /// No description provided for @eventTextureGrid.
  ///
  /// In it, this message translates to:
  /// **'Quadretti'**
  String get eventTextureGrid;

  /// No description provided for @eventTextureWaves.
  ///
  /// In it, this message translates to:
  /// **'Onde'**
  String get eventTextureWaves;

  /// No description provided for @eventIcon.
  ///
  /// In it, this message translates to:
  /// **'Icona'**
  String get eventIcon;

  /// No description provided for @eventIconDefault.
  ///
  /// In it, this message translates to:
  /// **'Predefinita'**
  String get eventIconDefault;

  /// No description provided for @eventIconDefaultHint.
  ///
  /// In it, this message translates to:
  /// **'Predefinita: l\'icona del calendario.'**
  String get eventIconDefaultHint;

  /// No description provided for @eventIconGroupGeneral.
  ///
  /// In it, this message translates to:
  /// **'Generale'**
  String get eventIconGroupGeneral;

  /// No description provided for @eventIconGroupWork.
  ///
  /// In it, this message translates to:
  /// **'Lavoro e studio'**
  String get eventIconGroupWork;

  /// No description provided for @eventIconGroupSport.
  ///
  /// In it, this message translates to:
  /// **'Sport'**
  String get eventIconGroupSport;

  /// No description provided for @eventIconGroupLeisure.
  ///
  /// In it, this message translates to:
  /// **'Tempo libero'**
  String get eventIconGroupLeisure;

  /// No description provided for @eventIconGroupTravel.
  ///
  /// In it, this message translates to:
  /// **'Viaggi'**
  String get eventIconGroupTravel;

  /// No description provided for @eventIconGroupHome.
  ///
  /// In it, this message translates to:
  /// **'Casa e salute'**
  String get eventIconGroupHome;

  /// No description provided for @eventIconEvent.
  ///
  /// In it, this message translates to:
  /// **'Evento'**
  String get eventIconEvent;

  /// No description provided for @eventIconStar.
  ///
  /// In it, this message translates to:
  /// **'Importante'**
  String get eventIconStar;

  /// No description provided for @eventIconHeart.
  ///
  /// In it, this message translates to:
  /// **'Preferito'**
  String get eventIconHeart;

  /// No description provided for @eventIconParty.
  ///
  /// In it, this message translates to:
  /// **'Festa'**
  String get eventIconParty;

  /// No description provided for @eventIconGift.
  ///
  /// In it, this message translates to:
  /// **'Regalo'**
  String get eventIconGift;

  /// No description provided for @eventIconMoney.
  ///
  /// In it, this message translates to:
  /// **'Pagamenti'**
  String get eventIconMoney;

  /// No description provided for @eventIconCall.
  ///
  /// In it, this message translates to:
  /// **'Chiamata'**
  String get eventIconCall;

  /// No description provided for @eventIconWork.
  ///
  /// In it, this message translates to:
  /// **'Lavoro'**
  String get eventIconWork;

  /// No description provided for @eventIconMeeting.
  ///
  /// In it, this message translates to:
  /// **'Riunione'**
  String get eventIconMeeting;

  /// No description provided for @eventIconComputer.
  ///
  /// In it, this message translates to:
  /// **'Computer'**
  String get eventIconComputer;

  /// No description provided for @eventIconPresentation.
  ///
  /// In it, this message translates to:
  /// **'Presentazione'**
  String get eventIconPresentation;

  /// No description provided for @eventIconSchool.
  ///
  /// In it, this message translates to:
  /// **'Scuola'**
  String get eventIconSchool;

  /// No description provided for @eventIconStudy.
  ///
  /// In it, this message translates to:
  /// **'Studio'**
  String get eventIconStudy;

  /// No description provided for @eventIconSport.
  ///
  /// In it, this message translates to:
  /// **'Palestra'**
  String get eventIconSport;

  /// No description provided for @eventIconRunning.
  ///
  /// In it, this message translates to:
  /// **'Corsa'**
  String get eventIconRunning;

  /// No description provided for @eventIconCycling.
  ///
  /// In it, this message translates to:
  /// **'Bicicletta'**
  String get eventIconCycling;

  /// No description provided for @eventIconSwimming.
  ///
  /// In it, this message translates to:
  /// **'Nuoto'**
  String get eventIconSwimming;

  /// No description provided for @eventIconSoccer.
  ///
  /// In it, this message translates to:
  /// **'Calcio'**
  String get eventIconSoccer;

  /// No description provided for @eventIconBasketball.
  ///
  /// In it, this message translates to:
  /// **'Basket'**
  String get eventIconBasketball;

  /// No description provided for @eventIconVolleyball.
  ///
  /// In it, this message translates to:
  /// **'Pallavolo'**
  String get eventIconVolleyball;

  /// No description provided for @eventIconTennis.
  ///
  /// In it, this message translates to:
  /// **'Tennis'**
  String get eventIconTennis;

  /// No description provided for @eventIconBaseball.
  ///
  /// In it, this message translates to:
  /// **'Baseball'**
  String get eventIconBaseball;

  /// No description provided for @eventIconFootball.
  ///
  /// In it, this message translates to:
  /// **'Football americano'**
  String get eventIconFootball;

  /// No description provided for @eventIconRugby.
  ///
  /// In it, this message translates to:
  /// **'Rugby'**
  String get eventIconRugby;

  /// No description provided for @eventIconGolf.
  ///
  /// In it, this message translates to:
  /// **'Golf'**
  String get eventIconGolf;

  /// No description provided for @eventIconHockey.
  ///
  /// In it, this message translates to:
  /// **'Hockey'**
  String get eventIconHockey;

  /// No description provided for @eventIconHandball.
  ///
  /// In it, this message translates to:
  /// **'Pallamano'**
  String get eventIconHandball;

  /// No description provided for @eventIconCricket.
  ///
  /// In it, this message translates to:
  /// **'Cricket'**
  String get eventIconCricket;

  /// No description provided for @eventIconHiking.
  ///
  /// In it, this message translates to:
  /// **'Escursionismo'**
  String get eventIconHiking;

  /// No description provided for @eventIconSkiing.
  ///
  /// In it, this message translates to:
  /// **'Sci'**
  String get eventIconSkiing;

  /// No description provided for @eventIconSnowboarding.
  ///
  /// In it, this message translates to:
  /// **'Snowboard'**
  String get eventIconSnowboarding;

  /// No description provided for @eventIconIceSkating.
  ///
  /// In it, this message translates to:
  /// **'Pattinaggio'**
  String get eventIconIceSkating;

  /// No description provided for @eventIconSurfing.
  ///
  /// In it, this message translates to:
  /// **'Surf'**
  String get eventIconSurfing;

  /// No description provided for @eventIconSailing.
  ///
  /// In it, this message translates to:
  /// **'Vela'**
  String get eventIconSailing;

  /// No description provided for @eventIconKayaking.
  ///
  /// In it, this message translates to:
  /// **'Canoa'**
  String get eventIconKayaking;

  /// No description provided for @eventIconRowing.
  ///
  /// In it, this message translates to:
  /// **'Canottaggio'**
  String get eventIconRowing;

  /// No description provided for @eventIconDiving.
  ///
  /// In it, this message translates to:
  /// **'Immersioni'**
  String get eventIconDiving;

  /// No description provided for @eventIconYoga.
  ///
  /// In it, this message translates to:
  /// **'Yoga'**
  String get eventIconYoga;

  /// No description provided for @eventIconGymnastics.
  ///
  /// In it, this message translates to:
  /// **'Ginnastica'**
  String get eventIconGymnastics;

  /// No description provided for @eventIconMartialArts.
  ///
  /// In it, this message translates to:
  /// **'Arti marziali'**
  String get eventIconMartialArts;

  /// No description provided for @eventIconBoxing.
  ///
  /// In it, this message translates to:
  /// **'Boxe'**
  String get eventIconBoxing;

  /// No description provided for @eventIconMotorsports.
  ///
  /// In it, this message translates to:
  /// **'Motori'**
  String get eventIconMotorsports;

  /// No description provided for @eventIconSkateboarding.
  ///
  /// In it, this message translates to:
  /// **'Skateboard'**
  String get eventIconSkateboarding;

  /// No description provided for @eventIconEsports.
  ///
  /// In it, this message translates to:
  /// **'Videogiochi'**
  String get eventIconEsports;

  /// No description provided for @eventIconMusic.
  ///
  /// In it, this message translates to:
  /// **'Musica'**
  String get eventIconMusic;

  /// No description provided for @eventIconMovie.
  ///
  /// In it, this message translates to:
  /// **'Cinema'**
  String get eventIconMovie;

  /// No description provided for @eventIconTheater.
  ///
  /// In it, this message translates to:
  /// **'Teatro'**
  String get eventIconTheater;

  /// No description provided for @eventIconMuseum.
  ///
  /// In it, this message translates to:
  /// **'Museo'**
  String get eventIconMuseum;

  /// No description provided for @eventIconArt.
  ///
  /// In it, this message translates to:
  /// **'Arte'**
  String get eventIconArt;

  /// No description provided for @eventIconPhoto.
  ///
  /// In it, this message translates to:
  /// **'Fotografia'**
  String get eventIconPhoto;

  /// No description provided for @eventIconRestaurant.
  ///
  /// In it, this message translates to:
  /// **'Ristorante'**
  String get eventIconRestaurant;

  /// No description provided for @eventIconPizza.
  ///
  /// In it, this message translates to:
  /// **'Pizza'**
  String get eventIconPizza;

  /// No description provided for @eventIconCoffee.
  ///
  /// In it, this message translates to:
  /// **'Caffè'**
  String get eventIconCoffee;

  /// No description provided for @eventIconBar.
  ///
  /// In it, this message translates to:
  /// **'Aperitivo'**
  String get eventIconBar;

  /// No description provided for @eventIconNature.
  ///
  /// In it, this message translates to:
  /// **'Natura'**
  String get eventIconNature;

  /// No description provided for @eventIconBeach.
  ///
  /// In it, this message translates to:
  /// **'Mare'**
  String get eventIconBeach;

  /// No description provided for @eventIconTravel.
  ///
  /// In it, this message translates to:
  /// **'Viaggio'**
  String get eventIconTravel;

  /// No description provided for @eventIconCar.
  ///
  /// In it, this message translates to:
  /// **'Auto'**
  String get eventIconCar;

  /// No description provided for @eventIconTrain.
  ///
  /// In it, this message translates to:
  /// **'Treno'**
  String get eventIconTrain;

  /// No description provided for @eventIconBus.
  ///
  /// In it, this message translates to:
  /// **'Autobus'**
  String get eventIconBus;

  /// No description provided for @eventIconBoat.
  ///
  /// In it, this message translates to:
  /// **'Nave'**
  String get eventIconBoat;

  /// No description provided for @eventIconHotel.
  ///
  /// In it, this message translates to:
  /// **'Hotel'**
  String get eventIconHotel;

  /// No description provided for @eventIconLuggage.
  ///
  /// In it, this message translates to:
  /// **'Bagagli'**
  String get eventIconLuggage;

  /// No description provided for @eventIconFuel.
  ///
  /// In it, this message translates to:
  /// **'Carburante'**
  String get eventIconFuel;

  /// No description provided for @eventIconHome.
  ///
  /// In it, this message translates to:
  /// **'Casa'**
  String get eventIconHome;

  /// No description provided for @eventIconShopping.
  ///
  /// In it, this message translates to:
  /// **'Spesa'**
  String get eventIconShopping;

  /// No description provided for @eventIconCleaning.
  ///
  /// In it, this message translates to:
  /// **'Pulizie'**
  String get eventIconCleaning;

  /// No description provided for @eventIconLaundry.
  ///
  /// In it, this message translates to:
  /// **'Bucato'**
  String get eventIconLaundry;

  /// No description provided for @eventIconRepair.
  ///
  /// In it, this message translates to:
  /// **'Riparazioni'**
  String get eventIconRepair;

  /// No description provided for @eventIconChildCare.
  ///
  /// In it, this message translates to:
  /// **'Bambini'**
  String get eventIconChildCare;

  /// No description provided for @eventIconPet.
  ///
  /// In it, this message translates to:
  /// **'Animali'**
  String get eventIconPet;

  /// No description provided for @eventIconHealth.
  ///
  /// In it, this message translates to:
  /// **'Salute'**
  String get eventIconHealth;

  /// No description provided for @eventIconMedication.
  ///
  /// In it, this message translates to:
  /// **'Farmaci'**
  String get eventIconMedication;

  /// No description provided for @eventIconSpa.
  ///
  /// In it, this message translates to:
  /// **'Benessere'**
  String get eventIconSpa;

  /// No description provided for @eventIconVolunteer.
  ///
  /// In it, this message translates to:
  /// **'Volontariato'**
  String get eventIconVolunteer;

  /// No description provided for @settingsEventAlertOffset.
  ///
  /// In it, this message translates to:
  /// **'Avviso degli eventi'**
  String get settingsEventAlertOffset;

  /// No description provided for @settingsEventAlertOffsetSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Proposto per i nuovi eventi con orario e per quelli importati senza avviso'**
  String get settingsEventAlertOffsetSubtitle;

  /// No description provided for @calendarAlertAt.
  ///
  /// In it, this message translates to:
  /// **'Alle {time}'**
  String calendarAlertAt(String time);

  /// No description provided for @calendarAlertBodyToday.
  ///
  /// In it, this message translates to:
  /// **'Oggi · {when}'**
  String calendarAlertBodyToday(String when);

  /// No description provided for @calendarAlertBodyTomorrow.
  ///
  /// In it, this message translates to:
  /// **'Domani · {when}'**
  String calendarAlertBodyTomorrow(String when);

  /// No description provided for @calendarEndTime.
  ///
  /// In it, this message translates to:
  /// **'Ora di fine'**
  String get calendarEndTime;

  /// No description provided for @calendarNoEndTime.
  ///
  /// In it, this message translates to:
  /// **'Nessuna'**
  String get calendarNoEndTime;

  /// No description provided for @calendarRemoveEndTime.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi ora di fine'**
  String get calendarRemoveEndTime;

  /// No description provided for @calendarBirthday.
  ///
  /// In it, this message translates to:
  /// **'Compleanno'**
  String get calendarBirthday;

  /// No description provided for @calendarNameDay.
  ///
  /// In it, this message translates to:
  /// **'Onomastico'**
  String get calendarNameDay;

  /// No description provided for @calendarRecurrence.
  ///
  /// In it, this message translates to:
  /// **'Ricorrenza'**
  String get calendarRecurrence;

  /// No description provided for @calendarLocationHint.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi luogo'**
  String get calendarLocationHint;

  /// No description provided for @calendarLocationOpenMaps.
  ///
  /// In it, this message translates to:
  /// **'Apri in Maps'**
  String get calendarLocationOpenMaps;

  /// No description provided for @calendarColor.
  ///
  /// In it, this message translates to:
  /// **'Colore'**
  String get calendarColor;

  /// No description provided for @calendarColorDefault.
  ///
  /// In it, this message translates to:
  /// **'Predefinito'**
  String get calendarColorDefault;

  /// No description provided for @calendarEventTitle.
  ///
  /// In it, this message translates to:
  /// **'Evento'**
  String get calendarEventTitle;

  /// No description provided for @calendarEntryTypeEvent.
  ///
  /// In it, this message translates to:
  /// **'Evento'**
  String get calendarEntryTypeEvent;

  /// No description provided for @calendarEntryTypeTask.
  ///
  /// In it, this message translates to:
  /// **'Task'**
  String get calendarEntryTypeTask;

  /// No description provided for @calendarDeleteEvent.
  ///
  /// In it, this message translates to:
  /// **'Elimina evento'**
  String get calendarDeleteEvent;

  /// No description provided for @calendarDuplicateEvent.
  ///
  /// In it, this message translates to:
  /// **'Duplica evento'**
  String get calendarDuplicateEvent;

  /// No description provided for @calendarDeleteEventConfirm.
  ///
  /// In it, this message translates to:
  /// **'Vuoi spostare questo evento nel cestino?'**
  String get calendarDeleteEventConfirm;

  /// No description provided for @calendarEventTrashed.
  ///
  /// In it, this message translates to:
  /// **'Evento spostato nel cestino'**
  String get calendarEventTrashed;

  /// No description provided for @calendarEventsTrashed.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{1 evento spostato nel cestino} other{{count} eventi spostati nel cestino}}'**
  String calendarEventsTrashed(int count);

  /// No description provided for @calendarSelectedCount.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{1 selezionato} other{{count} selezionati}}'**
  String calendarSelectedCount(int count);

  /// No description provided for @calendarSelected.
  ///
  /// In it, this message translates to:
  /// **'Selezionato'**
  String get calendarSelected;

  /// No description provided for @calendarCancelSelection.
  ///
  /// In it, this message translates to:
  /// **'Annulla selezione'**
  String get calendarCancelSelection;

  /// No description provided for @calendarDeleteSelectedTitle.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{Elimina evento} other{Elimina {count} eventi}}'**
  String calendarDeleteSelectedTitle(int count);

  /// No description provided for @calendarDeleteSelectedConfirm.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{Vuoi spostare l\'evento selezionato nel cestino? Se si ripete, va nel cestino tutta la serie.} other{Vuoi spostare i {count} eventi selezionati nel cestino? Per gli eventi che si ripetono va nel cestino tutta la serie.}}'**
  String calendarDeleteSelectedConfirm(int count);

  /// No description provided for @commonSelectAll.
  ///
  /// In it, this message translates to:
  /// **'Seleziona tutti'**
  String get commonSelectAll;

  /// No description provided for @calendarEventUnarchived.
  ///
  /// In it, this message translates to:
  /// **'Evento rimosso dall\'archivio'**
  String get calendarEventUnarchived;

  /// No description provided for @calendarTitleHint.
  ///
  /// In it, this message translates to:
  /// **'Titolo'**
  String get calendarTitleHint;

  /// No description provided for @calendarDescriptionHint.
  ///
  /// In it, this message translates to:
  /// **'Descrizione'**
  String get calendarDescriptionHint;

  /// No description provided for @calendarReminderNotificationTitle.
  ///
  /// In it, this message translates to:
  /// **'Promemoria evento'**
  String get calendarReminderNotificationTitle;

  /// No description provided for @eventRecurrenceNone.
  ///
  /// In it, this message translates to:
  /// **'Non ripetere'**
  String get eventRecurrenceNone;

  /// No description provided for @eventRecurrenceDaily.
  ///
  /// In it, this message translates to:
  /// **'Giornalmente'**
  String get eventRecurrenceDaily;

  /// No description provided for @eventRecurrenceWeekly.
  ///
  /// In it, this message translates to:
  /// **'Settimanalmente'**
  String get eventRecurrenceWeekly;

  /// No description provided for @eventRecurrenceMonthly.
  ///
  /// In it, this message translates to:
  /// **'Mensilmente'**
  String get eventRecurrenceMonthly;

  /// No description provided for @eventRecurrenceYearly.
  ///
  /// In it, this message translates to:
  /// **'Annualmente'**
  String get eventRecurrenceYearly;

  /// No description provided for @recurrenceEveryDays.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{Ogni giorno} other{Ogni {count} giorni}}'**
  String recurrenceEveryDays(int count);

  /// No description provided for @recurrenceEveryWeeks.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{Ogni settimana} other{Ogni {count} settimane}}'**
  String recurrenceEveryWeeks(int count);

  /// No description provided for @recurrenceEveryMonths.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{Ogni mese} other{Ogni {count} mesi}}'**
  String recurrenceEveryMonths(int count);

  /// No description provided for @recurrenceEveryYears.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{Ogni anno} other{Ogni {count} anni}}'**
  String recurrenceEveryYears(int count);

  /// No description provided for @recurrenceUnitDays.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{giorno} other{giorni}}'**
  String recurrenceUnitDays(int count);

  /// No description provided for @recurrenceUnitWeeks.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{settimana} other{settimane}}'**
  String recurrenceUnitWeeks(int count);

  /// No description provided for @recurrenceUnitMonths.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{mese} other{mesi}}'**
  String recurrenceUnitMonths(int count);

  /// No description provided for @recurrenceUnitYears.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{anno} other{anni}}'**
  String recurrenceUnitYears(int count);

  /// No description provided for @recurrenceRuleDetail.
  ///
  /// In it, this message translates to:
  /// **'{rule}: {detail}'**
  String recurrenceRuleDetail(String rule, String detail);

  /// No description provided for @recurrenceOnWeekdays.
  ///
  /// In it, this message translates to:
  /// **'{days}'**
  String recurrenceOnWeekdays(String days);

  /// No description provided for @recurrenceUntil.
  ///
  /// In it, this message translates to:
  /// **'{rule}, fino al {date}'**
  String recurrenceUntil(String rule, String date);

  /// No description provided for @recurrenceMonthDay.
  ///
  /// In it, this message translates to:
  /// **'il giorno {day}'**
  String recurrenceMonthDay(int day);

  /// No description provided for @recurrenceMonthWeekday.
  ///
  /// In it, this message translates to:
  /// **'{ordinal} {weekday}'**
  String recurrenceMonthWeekday(String ordinal, String weekday);

  /// No description provided for @recurrenceOrdinal.
  ///
  /// In it, this message translates to:
  /// **'{code, select, m1{il primo} m2{il secondo} m3{il terzo} m4{il quarto} m5{il quinto} mlast{l\'ultimo} f1{la prima} f2{la seconda} f3{la terza} f4{la quarta} f5{la quinta} other{l\'ultima}}'**
  String recurrenceOrdinal(String code);

  /// No description provided for @recurrencePresetWeekly.
  ///
  /// In it, this message translates to:
  /// **'Ogni settimana di {weekday}'**
  String recurrencePresetWeekly(String weekday);

  /// No description provided for @recurrencePresetWorkdays.
  ///
  /// In it, this message translates to:
  /// **'Ogni giorno feriale (lun–ven)'**
  String get recurrencePresetWorkdays;

  /// No description provided for @recurrencePresetMonthlyDay.
  ///
  /// In it, this message translates to:
  /// **'Ogni mese il giorno {day}'**
  String recurrencePresetMonthlyDay(int day);

  /// No description provided for @recurrencePresetMonthlyWeekday.
  ///
  /// In it, this message translates to:
  /// **'Ogni mese, {ordinal} {weekday}'**
  String recurrencePresetMonthlyWeekday(String ordinal, String weekday);

  /// No description provided for @recurrencePresetYearly.
  ///
  /// In it, this message translates to:
  /// **'Ogni anno il {date}'**
  String recurrencePresetYearly(String date);

  /// No description provided for @recurrenceCustom.
  ///
  /// In it, this message translates to:
  /// **'Personalizza…'**
  String get recurrenceCustom;

  /// No description provided for @recurrenceCustomTitle.
  ///
  /// In it, this message translates to:
  /// **'Ricorrenza personalizzata'**
  String get recurrenceCustomTitle;

  /// No description provided for @recurrenceRepeatEvery.
  ///
  /// In it, this message translates to:
  /// **'Ripeti ogni'**
  String get recurrenceRepeatEvery;

  /// No description provided for @recurrenceRepeatOn.
  ///
  /// In it, this message translates to:
  /// **'Ripeti di'**
  String get recurrenceRepeatOn;

  /// No description provided for @recurrenceEnds.
  ///
  /// In it, this message translates to:
  /// **'Termina'**
  String get recurrenceEnds;

  /// No description provided for @recurrenceEndsNever.
  ///
  /// In it, this message translates to:
  /// **'Mai'**
  String get recurrenceEndsNever;

  /// No description provided for @recurrenceEndsOn.
  ///
  /// In it, this message translates to:
  /// **'Il giorno'**
  String get recurrenceEndsOn;

  /// No description provided for @recurrenceEndsAfter.
  ///
  /// In it, this message translates to:
  /// **'Dopo'**
  String get recurrenceEndsAfter;

  /// No description provided for @recurrenceOccurrences.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{volta} other{volte}}'**
  String recurrenceOccurrences(int count);

  /// No description provided for @recurrenceExcludedDates.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{1 data esclusa} other{{count} date escluse}}'**
  String recurrenceExcludedDates(int count);

  /// No description provided for @recurrenceRestoreExcluded.
  ///
  /// In it, this message translates to:
  /// **'Ripristina'**
  String get recurrenceRestoreExcluded;

  /// No description provided for @calendarDeleteRecurringTitle.
  ///
  /// In it, this message translates to:
  /// **'Elimina evento ricorrente'**
  String get calendarDeleteRecurringTitle;

  /// No description provided for @calendarEditRecurringTitle.
  ///
  /// In it, this message translates to:
  /// **'Modifica evento ricorrente'**
  String get calendarEditRecurringTitle;

  /// No description provided for @calendarRecurringThisOccurrence.
  ///
  /// In it, this message translates to:
  /// **'Solo questo evento'**
  String get calendarRecurringThisOccurrence;

  /// No description provided for @calendarRecurringWholeSeries.
  ///
  /// In it, this message translates to:
  /// **'Tutti gli eventi della serie'**
  String get calendarRecurringWholeSeries;

  /// No description provided for @calendarOccurrenceDeleted.
  ///
  /// In it, this message translates to:
  /// **'Evento eliminato'**
  String get calendarOccurrenceDeleted;

  /// No description provided for @settingsIcsApproximated.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{1 ricorrenza è stata importata in modo approssimato: controllala nel calendario.} other{{count} ricorrenze sono state importate in modo approssimato: controllale nel calendario.}}'**
  String settingsIcsApproximated(int count);

  /// No description provided for @archiveEmptyNotes.
  ///
  /// In it, this message translates to:
  /// **'Nessuna nota archiviata'**
  String get archiveEmptyNotes;

  /// No description provided for @archiveEmptyTasks.
  ///
  /// In it, this message translates to:
  /// **'Nessun task archiviato'**
  String get archiveEmptyTasks;

  /// No description provided for @archiveEmptyEvents.
  ///
  /// In it, this message translates to:
  /// **'Nessun evento archiviato'**
  String get archiveEmptyEvents;

  /// No description provided for @trashEmptyAction.
  ///
  /// In it, this message translates to:
  /// **'Svuota'**
  String get trashEmptyAction;

  /// No description provided for @trashAutoDeleteInfo.
  ///
  /// In it, this message translates to:
  /// **'Gli elementi vengono eliminati definitivamente dopo 7 giorni.'**
  String get trashAutoDeleteInfo;

  /// No description provided for @trashEmptyEventsTitle.
  ///
  /// In it, this message translates to:
  /// **'Svuota eventi nel cestino'**
  String get trashEmptyEventsTitle;

  /// No description provided for @trashEmptyTasksTitle.
  ///
  /// In it, this message translates to:
  /// **'Svuota task nel cestino'**
  String get trashEmptyTasksTitle;

  /// No description provided for @trashEmptyNotesTitle.
  ///
  /// In it, this message translates to:
  /// **'Svuota note nel cestino'**
  String get trashEmptyNotesTitle;

  /// No description provided for @trashEmptyEventsConfirm.
  ///
  /// In it, this message translates to:
  /// **'Tutti gli eventi nel cestino verranno eliminati definitivamente. Task e note restano nel cestino.'**
  String get trashEmptyEventsConfirm;

  /// No description provided for @trashEmptyTasksConfirm.
  ///
  /// In it, this message translates to:
  /// **'Tutti i task nel cestino verranno eliminati definitivamente. Eventi e note restano nel cestino.'**
  String get trashEmptyTasksConfirm;

  /// No description provided for @trashEmptyNotesConfirm.
  ///
  /// In it, this message translates to:
  /// **'Tutte le note nel cestino verranno eliminate definitivamente. Eventi e task restano nel cestino.'**
  String get trashEmptyNotesConfirm;

  /// No description provided for @trashEmptyNotes.
  ///
  /// In it, this message translates to:
  /// **'Nessuna nota nel cestino'**
  String get trashEmptyNotes;

  /// No description provided for @trashEmptyTasks.
  ///
  /// In it, this message translates to:
  /// **'Nessun task nel cestino'**
  String get trashEmptyTasks;

  /// No description provided for @trashEmptyEvents.
  ///
  /// In it, this message translates to:
  /// **'Nessun evento nel cestino'**
  String get trashEmptyEvents;

  /// No description provided for @trashExpiresSoon.
  ///
  /// In it, this message translates to:
  /// **'Scade tra poco (eliminazione automatica)'**
  String get trashExpiresSoon;

  /// No description provided for @trashExpiresToday.
  ///
  /// In it, this message translates to:
  /// **'Scade oggi'**
  String get trashExpiresToday;

  /// No description provided for @trashExpiresInDays.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{Scade tra 1 giorno} other{Scade tra {count} giorni}}'**
  String trashExpiresInDays(int count);

  /// No description provided for @trashDeleteForever.
  ///
  /// In it, this message translates to:
  /// **'Elimina definitivamente'**
  String get trashDeleteForever;

  /// No description provided for @trashDeleteForeverConfirm.
  ///
  /// In it, this message translates to:
  /// **'La nota verrà eliminata in modo permanente.'**
  String get trashDeleteForeverConfirm;

  /// No description provided for @labelsNew.
  ///
  /// In it, this message translates to:
  /// **'Nuova etichetta'**
  String get labelsNew;

  /// No description provided for @labelsNameHint.
  ///
  /// In it, this message translates to:
  /// **'Nome etichetta'**
  String get labelsNameHint;

  /// No description provided for @labelsEmpty.
  ///
  /// In it, this message translates to:
  /// **'Nessuna etichetta'**
  String get labelsEmpty;

  /// No description provided for @labelsEmptyHint.
  ///
  /// In it, this message translates to:
  /// **'Crea una nuova etichetta o aggiungila da una nota.'**
  String get labelsEmptyHint;

  /// No description provided for @labelsRename.
  ///
  /// In it, this message translates to:
  /// **'Rinomina'**
  String get labelsRename;

  /// No description provided for @labelsRenameTitle.
  ///
  /// In it, this message translates to:
  /// **'Rinomina etichetta'**
  String get labelsRenameTitle;

  /// No description provided for @labelsDeleteTitle.
  ///
  /// In it, this message translates to:
  /// **'Elimina etichetta'**
  String get labelsDeleteTitle;

  /// No description provided for @labelsDeleteConfirm.
  ///
  /// In it, this message translates to:
  /// **'L\'etichetta \"{tag}\" verrà rimossa da tutte le note.'**
  String labelsDeleteConfirm(String tag);

  /// No description provided for @labelsNoteCount.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =0{Nessuna nota} =1{1 nota} other{{count} note}}'**
  String labelsNoteCount(int count);

  /// No description provided for @labelNotesEmpty.
  ///
  /// In it, this message translates to:
  /// **'Nessuna nota con questa etichetta'**
  String get labelNotesEmpty;

  /// No description provided for @editorLabels.
  ///
  /// In it, this message translates to:
  /// **'Etichette'**
  String get editorLabels;

  /// No description provided for @editorLabelsSearchHint.
  ///
  /// In it, this message translates to:
  /// **'Cerca o crea un\'etichetta...'**
  String get editorLabelsSearchHint;

  /// No description provided for @editorLabelsCreate.
  ///
  /// In it, this message translates to:
  /// **'Crea \"{name}\"'**
  String editorLabelsCreate(String name);

  /// No description provided for @editorLabelsEmpty.
  ///
  /// In it, this message translates to:
  /// **'Nessuna etichetta: scrivi un nome per crearne una.'**
  String get editorLabelsEmpty;

  /// No description provided for @statsTitle.
  ///
  /// In it, this message translates to:
  /// **'Statistiche'**
  String get statsTitle;

  /// No description provided for @statsOverview.
  ///
  /// In it, this message translates to:
  /// **'Panoramica'**
  String get statsOverview;

  /// No description provided for @statsOpenTasks.
  ///
  /// In it, this message translates to:
  /// **'Task da fare'**
  String get statsOpenTasks;

  /// No description provided for @statsEventsThisWeek.
  ///
  /// In it, this message translates to:
  /// **'Eventi questa settimana'**
  String get statsEventsThisWeek;

  /// No description provided for @statsCreatedThisWeek.
  ///
  /// In it, this message translates to:
  /// **'Creati questa settimana'**
  String get statsCreatedThisWeek;

  /// No description provided for @statsOverdue.
  ///
  /// In it, this message translates to:
  /// **'Scaduti'**
  String get statsOverdue;

  /// No description provided for @statsDueToday.
  ///
  /// In it, this message translates to:
  /// **'Oggi'**
  String get statsDueToday;

  /// No description provided for @statsDueThisWeek.
  ///
  /// In it, this message translates to:
  /// **'Entro domenica'**
  String get statsDueThisWeek;

  /// No description provided for @statsNoDueDate.
  ///
  /// In it, this message translates to:
  /// **'Senza scadenza'**
  String get statsNoDueDate;

  /// No description provided for @statsActivity.
  ///
  /// In it, this message translates to:
  /// **'Attività'**
  String get statsActivity;

  /// No description provided for @statsActivitySubtitle.
  ///
  /// In it, this message translates to:
  /// **'Elementi creati nelle ultime 12 settimane'**
  String get statsActivitySubtitle;

  /// No description provided for @statsNoActivity.
  ///
  /// In it, this message translates to:
  /// **'Nessun elemento creato nelle ultime 12 settimane'**
  String get statsNoActivity;

  /// No description provided for @statsMostActiveDay.
  ///
  /// In it, this message translates to:
  /// **'Giorno più attivo: {day}'**
  String statsMostActiveDay(String day);

  /// No description provided for @statsItemsCount.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{1 elemento} other{{count} elementi}}'**
  String statsItemsCount(int count);

  /// No description provided for @statsTopLabels.
  ///
  /// In it, this message translates to:
  /// **'Etichette più usate'**
  String get statsTopLabels;

  /// No description provided for @statsNoLabelsUsed.
  ///
  /// In it, this message translates to:
  /// **'Nessuna etichetta usata'**
  String get statsNoLabelsUsed;

  /// No description provided for @statsSummary.
  ///
  /// In it, this message translates to:
  /// **'Riepilogo'**
  String get statsSummary;

  /// No description provided for @statsActive.
  ///
  /// In it, this message translates to:
  /// **'Attivi'**
  String get statsActive;

  /// No description provided for @statsArchived.
  ///
  /// In it, this message translates to:
  /// **'Archiviati'**
  String get statsArchived;

  /// No description provided for @statsTrashed.
  ///
  /// In it, this message translates to:
  /// **'Eliminati'**
  String get statsTrashed;

  /// No description provided for @statsNoTasks.
  ///
  /// In it, this message translates to:
  /// **'Nessun task presente'**
  String get statsNoTasks;

  /// No description provided for @statsTaskCompletion.
  ///
  /// In it, this message translates to:
  /// **'Completamento task'**
  String get statsTaskCompletion;

  /// No description provided for @infoTitle.
  ///
  /// In it, this message translates to:
  /// **'Info su Taskenda'**
  String get infoTitle;

  /// No description provided for @infoTagline.
  ///
  /// In it, this message translates to:
  /// **'Note, attività e promemoria in un unico posto'**
  String get infoTagline;

  /// No description provided for @infoAboutTitle.
  ///
  /// In it, this message translates to:
  /// **'Cos\'è Taskenda'**
  String get infoAboutTitle;

  /// No description provided for @infoFeaturesTitle.
  ///
  /// In it, this message translates to:
  /// **'Funzionalità'**
  String get infoFeaturesTitle;

  /// No description provided for @infoFeatureNotesTitle.
  ///
  /// In it, this message translates to:
  /// **'Note'**
  String get infoFeatureNotesTitle;

  /// No description provided for @infoFeatureNotesText.
  ///
  /// In it, this message translates to:
  /// **'Testo formattato, liste di controllo, note vocali e condivisione con altri utenti'**
  String get infoFeatureNotesText;

  /// No description provided for @infoFeatureTasksTitle.
  ///
  /// In it, this message translates to:
  /// **'Attività e calendario'**
  String get infoFeatureTasksTitle;

  /// No description provided for @infoFeatureTasksText.
  ///
  /// In it, this message translates to:
  /// **'Organizza impegni ed eventi giorno per giorno'**
  String get infoFeatureTasksText;

  /// No description provided for @infoFeatureRemindersTitle.
  ///
  /// In it, this message translates to:
  /// **'Notifiche'**
  String get infoFeatureRemindersTitle;

  /// No description provided for @infoFeatureRemindersText.
  ///
  /// In it, this message translates to:
  /// **'Notifiche puntuali e widget nella schermata Home'**
  String get infoFeatureRemindersText;

  /// No description provided for @infoFeatureSyncTitle.
  ///
  /// In it, this message translates to:
  /// **'Sincronizzazione cifrata e backup'**
  String get infoFeatureSyncTitle;

  /// No description provided for @infoFeatureSyncText.
  ///
  /// In it, this message translates to:
  /// **'Dati sul tuo account cifrati end-to-end: solo tu e le persone con cui condividi possono leggerli. Backup ed esportazione in PDF, TXT, JSON, CSV e HTML'**
  String get infoFeatureSyncText;

  /// No description provided for @infoLinksTitle.
  ///
  /// In it, this message translates to:
  /// **'Link'**
  String get infoLinksTitle;

  /// No description provided for @infoLinkSource.
  ///
  /// In it, this message translates to:
  /// **'Codice sorgente'**
  String get infoLinkSource;

  /// No description provided for @infoLinkDeveloper.
  ///
  /// In it, this message translates to:
  /// **'Profilo GitHub'**
  String get infoLinkDeveloper;

  /// No description provided for @infoLinkContact.
  ///
  /// In it, this message translates to:
  /// **'Contatta lo sviluppatore'**
  String get infoLinkContact;

  /// No description provided for @infoLinkError.
  ///
  /// In it, this message translates to:
  /// **'Impossibile aprire il link'**
  String get infoLinkError;

  /// No description provided for @infoLinkWebsite.
  ///
  /// In it, this message translates to:
  /// **'Pagina del progetto'**
  String get infoLinkWebsite;

  /// No description provided for @infoLinkWebApp.
  ///
  /// In it, this message translates to:
  /// **'Versione web'**
  String get infoLinkWebApp;

  /// No description provided for @infoShareApp.
  ///
  /// In it, this message translates to:
  /// **'Condividi Taskenda'**
  String get infoShareApp;

  /// No description provided for @infoShareText.
  ///
  /// In it, this message translates to:
  /// **'Prova Taskenda, l\'app per note, task e calendario: {url}'**
  String infoShareText(String url);

  /// No description provided for @infoMadeBy.
  ///
  /// In it, this message translates to:
  /// **'Realizzato da {name}'**
  String infoMadeBy(String name);

  /// No description provided for @infoGuideOpen.
  ///
  /// In it, this message translates to:
  /// **'Guida introduttiva'**
  String get infoGuideOpen;

  /// No description provided for @infoChangelogTitle.
  ///
  /// In it, this message translates to:
  /// **'Novità'**
  String get infoChangelogTitle;

  /// No description provided for @infoLicensesTitle.
  ///
  /// In it, this message translates to:
  /// **'Licenze open source'**
  String get infoLicensesTitle;

  /// No description provided for @exportTitle.
  ///
  /// In it, this message translates to:
  /// **'Esporta note'**
  String get exportTitle;

  /// No description provided for @exportDestinationTitle.
  ///
  /// In it, this message translates to:
  /// **'Esporta'**
  String get exportDestinationTitle;

  /// No description provided for @exportSaveToDevice.
  ///
  /// In it, this message translates to:
  /// **'Salva sul dispositivo'**
  String get exportSaveToDevice;

  /// No description provided for @exportSaveToDeviceSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Scegli la cartella: Download, Drive, scheda SD…'**
  String get exportSaveToDeviceSubtitle;

  /// No description provided for @exportShareSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Invia a Drive, email o un\'altra app'**
  String get exportShareSubtitle;

  /// No description provided for @exportFileDone.
  ///
  /// In it, this message translates to:
  /// **'{format} esportato'**
  String exportFileDone(String format);

  /// No description provided for @exportFailed.
  ///
  /// In it, this message translates to:
  /// **'Esportazione non riuscita: {error}'**
  String exportFailed(String error);

  /// No description provided for @exportIntro.
  ///
  /// In it, this message translates to:
  /// **'Esporta tutte le note attive (escluse quelle nel cestino).'**
  String get exportIntro;

  /// No description provided for @exportPdfSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Salva le note in un file .pdf'**
  String get exportPdfSubtitle;

  /// No description provided for @exportTxtSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Salva le note in un file .txt'**
  String get exportTxtSubtitle;

  /// No description provided for @exportJsonSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Salva le note in un file .json'**
  String get exportJsonSubtitle;

  /// No description provided for @exportCsvSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Salva le note in un file .csv'**
  String get exportCsvSubtitle;

  /// No description provided for @exportHtmlSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Salva le note in un file .html'**
  String get exportHtmlSubtitle;

  /// No description provided for @exportDownload.
  ///
  /// In it, this message translates to:
  /// **'Scarica'**
  String get exportDownload;

  /// No description provided for @settingsBackupDataTitle.
  ///
  /// In it, this message translates to:
  /// **'Backup e dati'**
  String get settingsBackupDataTitle;

  /// No description provided for @settingsBackupDataSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Backup automatico, esportazione, importazione ed eliminazione dei dati'**
  String get settingsBackupDataSubtitle;

  /// No description provided for @settingsBackupTitle.
  ///
  /// In it, this message translates to:
  /// **'Backup'**
  String get settingsBackupTitle;

  /// No description provided for @settingsAutoBackup.
  ///
  /// In it, this message translates to:
  /// **'Backup automatico'**
  String get settingsAutoBackup;

  /// No description provided for @settingsAutoBackupSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Salva automaticamente i tuoi dati'**
  String get settingsAutoBackupSubtitle;

  /// No description provided for @settingsBackupFrequency.
  ///
  /// In it, this message translates to:
  /// **'Frequenza backup'**
  String get settingsBackupFrequency;

  /// No description provided for @settingsViewBackups.
  ///
  /// In it, this message translates to:
  /// **'Visualizza backup'**
  String get settingsViewBackups;

  /// No description provided for @settingsViewBackupsSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Gestisci i backup salvati'**
  String get settingsViewBackupsSubtitle;

  /// No description provided for @settingsExportCalendarJson.
  ///
  /// In it, this message translates to:
  /// **'Esporta calendario JSON'**
  String get settingsExportCalendarJson;

  /// No description provided for @settingsExportCalendarJsonSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Scarica gli eventi come file .json'**
  String get settingsExportCalendarJsonSubtitle;

  /// No description provided for @settingsImportCalendarJson.
  ///
  /// In it, this message translates to:
  /// **'Importa calendario JSON'**
  String get settingsImportCalendarJson;

  /// No description provided for @settingsImportCalendarJsonSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Ripristina gli eventi da un file .json'**
  String get settingsImportCalendarJsonSubtitle;

  /// No description provided for @settingsExportIcs.
  ///
  /// In it, this message translates to:
  /// **'Esporta calendario ICS'**
  String get settingsExportIcs;

  /// No description provided for @settingsExportIcsSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Esporta tutti gli eventi in un file .ics'**
  String get settingsExportIcsSubtitle;

  /// No description provided for @settingsImportIcs.
  ///
  /// In it, this message translates to:
  /// **'Importa file .ics'**
  String get settingsImportIcs;

  /// No description provided for @settingsImportIcsSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Importa eventi da un file .ics'**
  String get settingsImportIcsSubtitle;

  /// No description provided for @settingsClearCalendar.
  ///
  /// In it, this message translates to:
  /// **'Cancella eventi calendario'**
  String get settingsClearCalendar;

  /// No description provided for @settingsClearCalendarSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Rimuove tutti gli eventi dal calendario'**
  String get settingsClearCalendarSubtitle;

  /// No description provided for @settingsGlobalBackupTitle.
  ///
  /// In it, this message translates to:
  /// **'Backup globale'**
  String get settingsGlobalBackupTitle;

  /// No description provided for @settingsExportFullBackup.
  ///
  /// In it, this message translates to:
  /// **'Esporta backup completo'**
  String get settingsExportFullBackup;

  /// No description provided for @settingsExportFullBackupSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Scarica un file .json con note, task ed eventi'**
  String get settingsExportFullBackupSubtitle;

  /// No description provided for @settingsImportFullBackup.
  ///
  /// In it, this message translates to:
  /// **'Importa backup completo'**
  String get settingsImportFullBackup;

  /// No description provided for @settingsImportFullBackupSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Ripristina dati da un file .json di backup'**
  String get settingsImportFullBackupSubtitle;

  /// No description provided for @settingsClearAll.
  ///
  /// In it, this message translates to:
  /// **'Cancella tutti i dati'**
  String get settingsClearAll;

  /// No description provided for @settingsClearAllSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Elimina definitivamente note, task ed eventi'**
  String get settingsClearAllSubtitle;

  /// No description provided for @settingsAccountTitle.
  ///
  /// In it, this message translates to:
  /// **'Account'**
  String get settingsAccountTitle;

  /// No description provided for @settingsDeleteAccount.
  ///
  /// In it, this message translates to:
  /// **'Elimina account'**
  String get settingsDeleteAccount;

  /// No description provided for @settingsDeleteAccountSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Elimina definitivamente l\'account e tutti i suoi dati'**
  String get settingsDeleteAccountSubtitle;

  /// No description provided for @settingsExportNotesSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Esporta tutte le note in diversi formati'**
  String get settingsExportNotesSubtitle;

  /// No description provided for @settingsExportNotesJson.
  ///
  /// In it, this message translates to:
  /// **'Esporta note JSON'**
  String get settingsExportNotesJson;

  /// No description provided for @settingsExportNotesJsonSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Scarica le note come file .json'**
  String get settingsExportNotesJsonSubtitle;

  /// No description provided for @settingsImportNotesJson.
  ///
  /// In it, this message translates to:
  /// **'Importa note JSON'**
  String get settingsImportNotesJson;

  /// No description provided for @settingsImportNotesJsonSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Ripristina le note da un file .json'**
  String get settingsImportNotesJsonSubtitle;

  /// No description provided for @settingsClearNotes.
  ///
  /// In it, this message translates to:
  /// **'Cancella note'**
  String get settingsClearNotes;

  /// No description provided for @settingsClearNotesSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Rimuove tutte le note'**
  String get settingsClearNotesSubtitle;

  /// No description provided for @settingsLayout.
  ///
  /// In it, this message translates to:
  /// **'Layout'**
  String get settingsLayout;

  /// No description provided for @settingsLayoutGrid.
  ///
  /// In it, this message translates to:
  /// **'Griglia'**
  String get settingsLayoutGrid;

  /// No description provided for @settingsLayoutList.
  ///
  /// In it, this message translates to:
  /// **'Lista'**
  String get settingsLayoutList;

  /// No description provided for @settingsFabMenu.
  ///
  /// In it, this message translates to:
  /// **'Menu del pulsante +'**
  String get settingsFabMenu;

  /// No description provided for @settingsFabMenuOn.
  ///
  /// In it, this message translates to:
  /// **'Scegli tra nota, lista, task, audio e modello'**
  String get settingsFabMenuOn;

  /// No description provided for @settingsFabMenuOff.
  ///
  /// In it, this message translates to:
  /// **'Il pulsante + crea subito una nuova nota'**
  String get settingsFabMenuOff;

  /// No description provided for @settingsExportTasksJson.
  ///
  /// In it, this message translates to:
  /// **'Esporta task JSON'**
  String get settingsExportTasksJson;

  /// No description provided for @settingsExportTasksJsonSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Scarica i task come file .json'**
  String get settingsExportTasksJsonSubtitle;

  /// No description provided for @settingsImportTasksJson.
  ///
  /// In it, this message translates to:
  /// **'Importa task JSON'**
  String get settingsImportTasksJson;

  /// No description provided for @settingsImportTasksJsonSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Ripristina i task da un file .json'**
  String get settingsImportTasksJsonSubtitle;

  /// No description provided for @settingsClearTasks.
  ///
  /// In it, this message translates to:
  /// **'Cancella task'**
  String get settingsClearTasks;

  /// No description provided for @settingsClearTasksSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Rimuove tutti i task'**
  String get settingsClearTasksSubtitle;

  /// No description provided for @settingsShowCompleted.
  ///
  /// In it, this message translates to:
  /// **'Mostra task completati'**
  String get settingsShowCompleted;

  /// No description provided for @settingsShowCompletedSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Visualizza i task marcati come completati'**
  String get settingsShowCompletedSubtitle;

  /// No description provided for @settingsGroupByPriority.
  ///
  /// In it, this message translates to:
  /// **'Raggruppa per priorità'**
  String get settingsGroupByPriority;

  /// No description provided for @settingsGroupByPrioritySubtitle.
  ///
  /// In it, this message translates to:
  /// **'Ordina task per priorità (speciali in alto)'**
  String get settingsGroupByPrioritySubtitle;

  /// No description provided for @settingsRestoreBackup.
  ///
  /// In it, this message translates to:
  /// **'Ripristina backup'**
  String get settingsRestoreBackup;

  /// No description provided for @settingsReplaceAllConfirm.
  ///
  /// In it, this message translates to:
  /// **'I dati attuali (note, task ed eventi) verranno sostituiti con quelli del backup. Continuare?'**
  String get settingsReplaceAllConfirm;

  /// No description provided for @settingsRestoreSettingsToo.
  ///
  /// In it, this message translates to:
  /// **'Ripristina anche le impostazioni'**
  String get settingsRestoreSettingsToo;

  /// No description provided for @settingsRestoreSettingsTooSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Tema, lingua, schermata iniziale, viste e preferenze di calendario, attività e note'**
  String get settingsRestoreSettingsTooSubtitle;

  /// No description provided for @settingsBackupReadFailed.
  ///
  /// In it, this message translates to:
  /// **'Impossibile leggere il backup.'**
  String get settingsBackupReadFailed;

  /// No description provided for @settingsBackupRestored.
  ///
  /// In it, this message translates to:
  /// **'Backup ripristinato con successo.'**
  String get settingsBackupRestored;

  /// No description provided for @settingsNoBackups.
  ///
  /// In it, this message translates to:
  /// **'Nessun backup disponibile'**
  String get settingsNoBackups;

  /// No description provided for @settingsBackupsAvailable.
  ///
  /// In it, this message translates to:
  /// **'Backup disponibili'**
  String get settingsBackupsAvailable;

  /// No description provided for @settingsImport.
  ///
  /// In it, this message translates to:
  /// **'Importa'**
  String get settingsImport;

  /// No description provided for @settingsBackupExported.
  ///
  /// In it, this message translates to:
  /// **'Backup esportato'**
  String get settingsBackupExported;

  /// No description provided for @settingsImportBackupTitle.
  ///
  /// In it, this message translates to:
  /// **'Importa backup'**
  String get settingsImportBackupTitle;

  /// No description provided for @settingsBackupImported.
  ///
  /// In it, this message translates to:
  /// **'Backup importato con successo.'**
  String get settingsBackupImported;

  /// No description provided for @settingsBackupWrongApp.
  ///
  /// In it, this message translates to:
  /// **'Questo file non è un backup di Taskenda.'**
  String get settingsBackupWrongApp;

  /// No description provided for @settingsBackupTooNew.
  ///
  /// In it, this message translates to:
  /// **'Questo backup è stato creato da una versione più recente di Taskenda: aggiorna l\'app per importarlo.'**
  String get settingsBackupTooNew;

  /// No description provided for @settingsClearAllConfirm.
  ///
  /// In it, this message translates to:
  /// **'Tutti i dati (note, task ed eventi) verranno eliminati definitivamente. Questa operazione è irreversibile. Continuare?'**
  String get settingsClearAllConfirm;

  /// No description provided for @settingsAllCleared.
  ///
  /// In it, this message translates to:
  /// **'Tutti i dati sono stati eliminati.'**
  String get settingsAllCleared;

  /// No description provided for @settingsDeleteAll.
  ///
  /// In it, this message translates to:
  /// **'Elimina tutto'**
  String get settingsDeleteAll;

  /// No description provided for @settingsNotesExported.
  ///
  /// In it, this message translates to:
  /// **'Note esportate'**
  String get settingsNotesExported;

  /// No description provided for @settingsImportNotesTitle.
  ///
  /// In it, this message translates to:
  /// **'Importa note'**
  String get settingsImportNotesTitle;

  /// No description provided for @settingsReplaceNotesConfirm.
  ///
  /// In it, this message translates to:
  /// **'Le note attuali verranno sostituite con quelle del file. Continuare?'**
  String get settingsReplaceNotesConfirm;

  /// No description provided for @settingsNotesImported.
  ///
  /// In it, this message translates to:
  /// **'Note importate con successo.'**
  String get settingsNotesImported;

  /// No description provided for @settingsClearNotesConfirm.
  ///
  /// In it, this message translates to:
  /// **'Tutte le note verranno eliminate definitivamente. Continuare?'**
  String get settingsClearNotesConfirm;

  /// No description provided for @settingsNotesCleared.
  ///
  /// In it, this message translates to:
  /// **'Tutte le note sono state eliminate.'**
  String get settingsNotesCleared;

  /// No description provided for @settingsTasksExported.
  ///
  /// In it, this message translates to:
  /// **'Task esportati'**
  String get settingsTasksExported;

  /// No description provided for @settingsImportTasksTitle.
  ///
  /// In it, this message translates to:
  /// **'Importa task'**
  String get settingsImportTasksTitle;

  /// No description provided for @settingsReplaceTasksConfirm.
  ///
  /// In it, this message translates to:
  /// **'I task attuali verranno sostituiti con quelli del file. Continuare?'**
  String get settingsReplaceTasksConfirm;

  /// No description provided for @settingsTasksImported.
  ///
  /// In it, this message translates to:
  /// **'Task importati con successo.'**
  String get settingsTasksImported;

  /// No description provided for @settingsClearTasksConfirm.
  ///
  /// In it, this message translates to:
  /// **'Tutti i task verranno eliminati definitivamente. Continuare?'**
  String get settingsClearTasksConfirm;

  /// No description provided for @settingsTasksCleared.
  ///
  /// In it, this message translates to:
  /// **'Tutti i task sono stati eliminati.'**
  String get settingsTasksCleared;

  /// No description provided for @settingsCalendarExported.
  ///
  /// In it, this message translates to:
  /// **'Calendario esportato'**
  String get settingsCalendarExported;

  /// No description provided for @settingsImportCalendarTitle.
  ///
  /// In it, this message translates to:
  /// **'Importa calendario'**
  String get settingsImportCalendarTitle;

  /// No description provided for @settingsReplaceCalendarConfirm.
  ///
  /// In it, this message translates to:
  /// **'Gli eventi attuali verranno sostituiti con quelli del file. Continuare?'**
  String get settingsReplaceCalendarConfirm;

  /// No description provided for @settingsCalendarImported.
  ///
  /// In it, this message translates to:
  /// **'Calendario importato con successo.'**
  String get settingsCalendarImported;

  /// No description provided for @settingsClearEventsTitle.
  ///
  /// In it, this message translates to:
  /// **'Cancella eventi'**
  String get settingsClearEventsTitle;

  /// No description provided for @settingsClearCalendarConfirm.
  ///
  /// In it, this message translates to:
  /// **'Tutti gli eventi del calendario verranno eliminati definitivamente. Continuare?'**
  String get settingsClearCalendarConfirm;

  /// No description provided for @settingsCalendarCleared.
  ///
  /// In it, this message translates to:
  /// **'Tutti gli eventi sono stati eliminati.'**
  String get settingsCalendarCleared;

  /// No description provided for @settingsNoEventsToExport.
  ///
  /// In it, this message translates to:
  /// **'Nessun evento da esportare.'**
  String get settingsNoEventsToExport;

  /// No description provided for @settingsIcsExported.
  ///
  /// In it, this message translates to:
  /// **'Calendario ICS esportato'**
  String get settingsIcsExported;

  /// No description provided for @settingsNoEventsInFile.
  ///
  /// In it, this message translates to:
  /// **'Nessun evento trovato nel file.'**
  String get settingsNoEventsInFile;

  /// No description provided for @settingsDeleteAccountConfirm.
  ///
  /// In it, this message translates to:
  /// **'L\'account e tutti i suoi dati (note, task ed eventi) verranno eliminati definitivamente da tutti i dispositivi. Questa operazione è irreversibile: se vuoi conservare i dati, esporta prima un backup completo. Continuare?'**
  String get settingsDeleteAccountConfirm;

  /// No description provided for @settingsConfirmPassword.
  ///
  /// In it, this message translates to:
  /// **'Conferma la password'**
  String get settingsConfirmPassword;

  /// No description provided for @settingsDeleteAccountFailed.
  ///
  /// In it, this message translates to:
  /// **'Impossibile eliminare l\'account. Controlla la connessione e riprova.'**
  String get settingsDeleteAccountFailed;

  /// No description provided for @settingsAccountDeleted.
  ///
  /// In it, this message translates to:
  /// **'Account eliminato.'**
  String get settingsAccountDeleted;

  /// No description provided for @settingsImportError.
  ///
  /// In it, this message translates to:
  /// **'Errore durante l\'importazione: {error}'**
  String settingsImportError(String error);

  /// No description provided for @settingsBackupsLoadError.
  ///
  /// In it, this message translates to:
  /// **'Errore nel caricamento dei backup: {error}'**
  String settingsBackupsLoadError(String error);

  /// No description provided for @settingsIcsImported.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{1 evento importato nel calendario.} other{{count} eventi importati nel calendario.}}'**
  String settingsIcsImported(int count);

  /// No description provided for @infoVersion.
  ///
  /// In it, this message translates to:
  /// **'Versione {version}'**
  String infoVersion(String version);

  /// No description provided for @infoDescription.
  ///
  /// In it, this message translates to:
  /// **'Taskenda raccoglie note, liste di controllo, attività ed eventi del calendario, sincronizzati sul tuo account con la cifratura end-to-end e disponibili su ogni dispositivo.'**
  String get infoDescription;

  /// No description provided for @statsCompletedOf.
  ///
  /// In it, this message translates to:
  /// **'Completati: {completed} / {total}'**
  String statsCompletedOf(int completed, int total);

  /// No description provided for @exportPdfError.
  ///
  /// In it, this message translates to:
  /// **'Errore PDF: {error}'**
  String exportPdfError(String error);

  /// No description provided for @exportEmptyNote.
  ///
  /// In it, this message translates to:
  /// **'(nota vuota)'**
  String get exportEmptyNote;

  /// No description provided for @exportModified.
  ///
  /// In it, this message translates to:
  /// **'Modificata: {date}'**
  String exportModified(String date);

  /// No description provided for @exportLabels.
  ///
  /// In it, this message translates to:
  /// **'Etichette: {labels}'**
  String exportLabels(String labels);

  /// No description provided for @exportDateTimePattern.
  ///
  /// In it, this message translates to:
  /// **'d MMM y \'alle\' HH:mm'**
  String get exportDateTimePattern;

  /// No description provided for @exportCsvHeader.
  ///
  /// In it, this message translates to:
  /// **'id,titolo,contenuto,tipo,etichette,fissata,creata,modificata'**
  String get exportCsvHeader;

  /// No description provided for @exportHtmlHeading.
  ///
  /// In it, this message translates to:
  /// **'Export note – {date}'**
  String exportHtmlHeading(String date);

  /// No description provided for @notificationChannelName.
  ///
  /// In it, this message translates to:
  /// **'Promemoria'**
  String get notificationChannelName;

  /// No description provided for @notificationChannelDescription.
  ///
  /// In it, this message translates to:
  /// **'Notifiche per i promemoria di Taskenda'**
  String get notificationChannelDescription;

  /// No description provided for @notificationTargetNotFound.
  ///
  /// In it, this message translates to:
  /// **'Elemento del promemoria non trovato'**
  String get notificationTargetNotFound;

  /// No description provided for @widgetNotesEmpty.
  ///
  /// In it, this message translates to:
  /// **'Nessuna nota'**
  String get widgetNotesEmpty;

  /// No description provided for @widgetTasksEmpty.
  ///
  /// In it, this message translates to:
  /// **'Nessun task da completare'**
  String get widgetTasksEmpty;

  /// No description provided for @widgetCalendarEmpty.
  ///
  /// In it, this message translates to:
  /// **'Nessun impegno nelle prossime due settimane'**
  String get widgetCalendarEmpty;

  /// No description provided for @infoPrivacyOpen.
  ///
  /// In it, this message translates to:
  /// **'Informativa sulla privacy'**
  String get infoPrivacyOpen;

  /// No description provided for @privacyPolicyTitle.
  ///
  /// In it, this message translates to:
  /// **'Informativa sulla privacy'**
  String get privacyPolicyTitle;

  /// No description provided for @privacyPolicyIntro.
  ///
  /// In it, this message translates to:
  /// **'Taskenda è un\'app per note, task e calendario. Questa informativa spiega quali dati tratta, perché e come puoi controllarli. Taskenda non mostra pubblicità, non usa strumenti di analisi o di tracciamento e non vende né cede i tuoi dati.'**
  String get privacyPolicyIntro;

  /// No description provided for @privacyPolicyLastUpdated.
  ///
  /// In it, this message translates to:
  /// **'Ultimo aggiornamento: {date}'**
  String privacyPolicyLastUpdated(String date);

  /// No description provided for @privacyPolicyOnlineVersion.
  ///
  /// In it, this message translates to:
  /// **'Versione online'**
  String get privacyPolicyOnlineVersion;

  /// No description provided for @privacyPolicyOnlineVersionSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Leggi l\'informativa sul web'**
  String get privacyPolicyOnlineVersionSubtitle;

  /// No description provided for @policy_section_controller_title.
  ///
  /// In it, this message translates to:
  /// **'1. Titolare del trattamento'**
  String get policy_section_controller_title;

  /// No description provided for @policy_section_controller_text.
  ///
  /// In it, this message translates to:
  /// **'Il titolare del trattamento è {name}, sviluppatore di Taskenda. Per qualsiasi domanda sulla privacy o per esercitare i tuoi diritti puoi scrivere a {email}.'**
  String policy_section_controller_text(String name, String email);

  /// No description provided for @policy_section_data_title.
  ///
  /// In it, this message translates to:
  /// **'2. Dati che raccogliamo'**
  String get policy_section_data_title;

  /// No description provided for @policy_section_data_text.
  ///
  /// In it, this message translates to:
  /// **'• Account: l\'indirizzo email con cui ti registri; la password è gestita da Firebase Authentication e non è mai visibile allo sviluppatore. Se accedi con Google, Google condivide con Firebase nome, email, foto del profilo e identificativo del tuo account Google. Firebase registra anche la data di creazione dell\'account e dell\'ultimo accesso.\n• Contenuti: note (titolo, testo, liste di controllo, etichette, colori e stile, promemoria, collegamenti tra note, cronologia delle modifiche), task ed elenchi (sottotask, scadenze, ricorrenze, priorità), eventi del calendario (compreso il luogo) ed etichette. Sono cifrati end-to-end sul tuo dispositivo (vedi il punto 4).\n• Note audio: le registrazioni restano solo sul dispositivo; con la nota vengono sincronizzati soltanto nome, durata e percorso del file.\n• Cifratura: le tue chiavi di cifratura sono protette dalla passkey di Taskenda, custodita dal gestore di password del tuo dispositivo (ad esempio il Gestore password di Google, che la sincronizza con cifratura end-to-end), e, se lo crei, da un codice di recupero che conosci solo tu. Il segreto della passkey e il codice di recupero non lasciano mai il tuo dispositivo. Sul tuo account vengono salvate le tue chiavi di cifratura, protette in questo modo e quindi inutilizzabili senza la passkey o il codice di recupero, l\'identificativo della passkey e una chiave pubblica che gli altri utenti usano per condividere elementi con te.\n• Condivisione: per permettere ad altri di condividere note, task ed eventi con te, la tua email e il tuo nome vengono salvati in un elenco consultabile solo conoscendo l\'email esatta. Quando condividi un elemento, le persone che aggiungi ne vedono il contenuto, il tuo nome e la tua email, e tu vedi i loro; pin, archivio, promemoria, avvisi ed etichette restano personali. Per avvisarti quando qualcuno condivide qualcosa con te, l\'app salva per ogni dispositivo un identificativo per le notifiche push (token di Firebase Cloud Messaging) e la lingua dell\'app; viene cancellato quando esci dall\'account su quel dispositivo.\n• Preferenze: lingua, tema, sezione iniziale, layout, ordinamenti, opzioni di note, task e calendario e orari degli avvisi vengono salvati anche sul tuo account, così li ritrovi su web e su un nuovo dispositivo dopo l\'accesso.\n• Sul dispositivo: una copia delle preferenze, la guida introduttiva e le novità già viste, le impostazioni dei backup automatici, i backup automatici, una copia dei dati per l\'uso offline, i promemoria programmati, le chiavi di cifratura sbloccate (protette dal sistema; sul web restano nella scheda del browser, o nel browser se scegli di ricordarle) e i dati mostrati dai widget della schermata Home (titoli e anteprime di note, task e impegni). Sul web le preferenze sono salvate nel browser.'**
  String get policy_section_data_text;

  /// No description provided for @policy_section_use_title.
  ///
  /// In it, this message translates to:
  /// **'3. Come usiamo i dati'**
  String get policy_section_use_title;

  /// No description provided for @policy_section_use_text.
  ///
  /// In it, this message translates to:
  /// **'I dati servono solo a far funzionare Taskenda: accedere al tuo account, salvare i tuoi contenuti e sincronizzarli tra i tuoi dispositivi, inviarti le notifiche e i promemoria che imposti e creare i backup. La tua email viene usata solo per l\'accesso e, se lo chiedi, per inviarti il link per reimpostare la password. Nessuna profilazione, nessuna pubblicità, nessuna analisi statistica né segnalazione automatica degli errori.'**
  String get policy_section_use_text;

  /// No description provided for @policy_section_storage_title.
  ///
  /// In it, this message translates to:
  /// **'4. Dove sono conservati'**
  String get policy_section_storage_title;

  /// No description provided for @policy_section_storage_text.
  ///
  /// In it, this message translates to:
  /// **'Account e contenuti sono conservati su Google Firebase (Firebase Authentication e Cloud Firestore), servizi forniti da Google. I contenuti sono conservati su server nell\'Unione europea, mentre Firebase Authentication può trattare i dati anche fuori dall\'Unione europea: il trasferimento avviene con le garanzie previste dai termini di Google Firebase. Note, task, eventi, etichette ed elenchi sono cifrati end-to-end: vengono cifrati sul tuo dispositivo prima di essere salvati e possono leggerli solo tu e le persone con cui condividi un elemento, non lo sviluppatore né Google. Sul server restano leggibili solo le informazioni tecniche che servono a far funzionare l\'app: quanti elementi hai, le date di creazione, modifica ed eliminazione, se un elemento è fissato, archiviato o nel cestino, il suo ordine, gli orari di promemoria e avvisi e con chi lo condividi. Se al primo accesso non è possibile creare la passkey e scegli di continuare senza cifratura, i tuoi contenuti vengono salvati senza cifratura end-to-end e sono protetti dalle regole di sicurezza del database, finché non la attivi da Impostazioni → Sicurezza; gli elementi cifrati di altri utenti non possono essere condivisi con te finché non la attivi. I dati viaggiano cifrati e le regole di sicurezza del database fanno sì che solo il tuo account possa leggere e modificare i tuoi contenuti, oltre alle persone con cui scegli di condividere un elemento. Le notifiche di condivisione sono inviate tramite Firebase Cloud Messaging, un servizio di Google, e contengono solo il nome di chi condivide. Lo sviluppatore non consulta i tuoi contenuti e non li condivide con nessuno.\n\nMentre scrivi il luogo di un evento, il testo digitato, la lingua dell\'app e il paese impostato sul dispositivo passano dal server di Taskenda (Firebase Cloud Functions) al servizio Google Places di Google per suggerirti luoghi e indirizzi: non viene inviato nient\'altro, né la tua posizione né i dati del tuo account, e Google non riceve il tuo indirizzo IP. Se tocchi il luogo per aprirlo in Maps, la ricerca passa all\'app o al sito di Google Maps.'**
  String get policy_section_storage_text;

  /// No description provided for @policy_section_device_title.
  ///
  /// In it, this message translates to:
  /// **'5. Elaborazione sul dispositivo'**
  String get policy_section_device_title;

  /// No description provided for @policy_section_device_text.
  ///
  /// In it, this message translates to:
  /// **'Alcune funzioni lavorano solo sul dispositivo e non inviano nulla allo sviluppatore né a terzi:\n• registrazione e riproduzione delle note audio;\n• esportazione delle note in PDF, TXT, JSON, CSV e HTML, esportazione e importazione di backup e calendari (ICS);\n• backup automatici, salvati in una cartella privata dell\'app (al massimo gli ultimi 30);\n• statistiche, promemoria e widget della schermata Home.\nI file che esporti o condividi finiscono dove scegli tu (ad esempio una cartella o un\'altra app).'**
  String get policy_section_device_text;

  /// No description provided for @policy_section_permissions_title.
  ///
  /// In it, this message translates to:
  /// **'6. Permessi'**
  String get policy_section_permissions_title;

  /// No description provided for @policy_section_permissions_text.
  ///
  /// In it, this message translates to:
  /// **'Su Android Taskenda usa questi permessi:\n• Microfono: solo per registrare le note audio, quando avvii una registrazione.\n• Notifiche: per mostrarti i promemoria e le notifiche di task ed eventi.\n• Sveglie e promemoria esatti: per far scattare i promemoria all\'orario impostato.\n• Avvio all\'accensione: per riprogrammare i promemoria dopo il riavvio del telefono.\n• Mantenere attivo il dispositivo e vibrazione: per consegnare i promemoria anche in standby.\n• Servizio in primo piano: richiesto dal componente di Android che esegue le attività in background, come l\'aggiornamento del widget della schermata Home.\n• Internet e stato della rete: per sincronizzare i dati con Firebase e capire quando sei offline.\nTaskenda non accede a posizione, contatti, fotocamera, foto o file del telefono: i file da importare li scegli tu dal selettore di sistema.'**
  String get policy_section_permissions_text;

  /// No description provided for @policy_section_retention_title.
  ///
  /// In it, this message translates to:
  /// **'7. Conservazione e cancellazione'**
  String get policy_section_retention_title;

  /// No description provided for @policy_section_retention_text.
  ///
  /// In it, this message translates to:
  /// **'I tuoi dati restano finché mantieni l\'account. Gli elementi nel cestino vengono eliminati definitivamente dopo 7 giorni. Puoi eliminare l\'account e tutti i dati da Impostazioni > Account > Elimina account: vengono cancellati l\'account e i contenuti su Firebase, compresi note, task ed eventi che hai condiviso (che spariscono anche per i collaboratori) e gli identificativi per le notifiche, vieni rimosso dagli elementi che altri hanno condiviso con te, la tua email esce dall\'elenco usato per la condivisione, vengono cancellate le tue chiavi di cifratura e, su questo dispositivo, vengono cancellati i promemoria e i backup automatici. Prima puoi esportare tutto da Impostazioni > Backup e dati > Backup globale. Eventuali copie residue nei sistemi di Google vengono rimosse nei tempi previsti da Firebase. Uscire dall\'account non cancella i dati; disinstallando l\'app vengono rimossi i dati salvati sul dispositivo, comprese le note audio. Se perdi sia la passkey sia il codice di recupero, nessuno può recuperare i tuoi dati cifrati: puoi solo reimpostare la cifratura, che li elimina. Puoi anche chiedere la cancellazione scrivendo a {email}.'**
  String policy_section_retention_text(String email);

  /// No description provided for @policy_section_rights_title.
  ///
  /// In it, this message translates to:
  /// **'8. I tuoi diritti'**
  String get policy_section_rights_title;

  /// No description provided for @policy_section_rights_text.
  ///
  /// In it, this message translates to:
  /// **'In base al GDPR hai diritto di:\n• accedere ai tuoi dati ed esportarli (anche direttamente dall\'app);\n• correggerli;\n• cancellarli;\n• chiedere informazioni su come vengono trattati.\nPer esercitarli scrivi a {email}. Hai anche il diritto di presentare reclamo all\'autorità di controllo del tuo Paese (in Italia il Garante per la protezione dei dati personali).'**
  String policy_section_rights_text(String email);

  /// No description provided for @policy_section_children_title.
  ///
  /// In it, this message translates to:
  /// **'9. Minori'**
  String get policy_section_children_title;

  /// No description provided for @policy_section_children_text.
  ///
  /// In it, this message translates to:
  /// **'Taskenda non è rivolta ai minori di 14 anni, l\'età minima in Italia per acconsentire da soli ai servizi online. Sotto questa età puoi usarla solo con il consenso di un genitore o di chi ne fa le veci. Nei Paesi che prevedono un\'età diversa vale quella stabilita dalla legge locale.'**
  String get policy_section_children_text;

  /// No description provided for @policy_section_changes_title.
  ///
  /// In it, this message translates to:
  /// **'10. Modifiche'**
  String get policy_section_changes_title;

  /// No description provided for @policy_section_changes_text.
  ///
  /// In it, this message translates to:
  /// **'Se questa informativa cambia, la nuova versione sarà disponibile nell\'app (Info app > Informativa sulla privacy) e online, con la data dell\'ultimo aggiornamento.'**
  String get policy_section_changes_text;

  /// No description provided for @shareCollaboratorsTitle.
  ///
  /// In it, this message translates to:
  /// **'Collaboratori'**
  String get shareCollaboratorsTitle;

  /// No description provided for @shareEmailHint.
  ///
  /// In it, this message translates to:
  /// **'Email di chi usa Taskenda'**
  String get shareEmailHint;

  /// No description provided for @shareAdd.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi'**
  String get shareAdd;

  /// No description provided for @shareSuggestions.
  ///
  /// In it, this message translates to:
  /// **'Persone già scelte'**
  String get shareSuggestions;

  /// No description provided for @shareOwner.
  ///
  /// In it, this message translates to:
  /// **'Proprietario'**
  String get shareOwner;

  /// No description provided for @shareYouSuffix.
  ///
  /// In it, this message translates to:
  /// **'{name} (tu)'**
  String shareYouSuffix(String name);

  /// No description provided for @shareRemoveTooltip.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi collaboratore'**
  String get shareRemoveTooltip;

  /// No description provided for @shareErrorNotFound.
  ///
  /// In it, this message translates to:
  /// **'Nessuno usa Taskenda con questa email. Chiedi alla persona di installare l\'app e accedere almeno una volta.'**
  String get shareErrorNotFound;

  /// No description provided for @shareErrorSelf.
  ///
  /// In it, this message translates to:
  /// **'Non puoi aggiungere te stesso.'**
  String get shareErrorSelf;

  /// No description provided for @shareErrorAlreadyAdded.
  ///
  /// In it, this message translates to:
  /// **'Questa persona è già tra i collaboratori.'**
  String get shareErrorAlreadyAdded;

  /// No description provided for @sharePersonalInfo.
  ///
  /// In it, this message translates to:
  /// **'I collaboratori vedono e modificano titolo, testo, checklist e colori. Fissate, archivio, promemoria, etichette e cestino restano personali. Le note audio e i collegamenti ad altre note non vengono condivisi.'**
  String get sharePersonalInfo;

  /// No description provided for @shareLeave.
  ///
  /// In it, this message translates to:
  /// **'Rimuovimi dalla condivisione'**
  String get shareLeave;

  /// No description provided for @shareLeaveConfirmTitle.
  ///
  /// In it, this message translates to:
  /// **'Uscire dalla condivisione?'**
  String get shareLeaveConfirmTitle;

  /// No description provided for @shareLeaveConfirmMessage.
  ///
  /// In it, this message translates to:
  /// **'Non lo vedrai più. Il proprietario potrà aggiungerti di nuovo.'**
  String get shareLeaveConfirmMessage;

  /// No description provided for @shareLeaveConfirm.
  ///
  /// In it, this message translates to:
  /// **'Rimuovimi'**
  String get shareLeaveConfirm;

  /// No description provided for @shareLeft.
  ///
  /// In it, this message translates to:
  /// **'Non fai più parte della condivisione'**
  String get shareLeft;

  /// No description provided for @shareSaveFirst.
  ///
  /// In it, this message translates to:
  /// **'Scrivi qualcosa nella nota prima di aggiungere collaboratori'**
  String get shareSaveFirst;

  /// No description provided for @shareSharedLabel.
  ///
  /// In it, this message translates to:
  /// **'Condiviso'**
  String get shareSharedLabel;

  /// No description provided for @shareUnseenEditLabel.
  ///
  /// In it, this message translates to:
  /// **'Condiviso, con modifiche nuove'**
  String get shareUnseenEditLabel;

  /// No description provided for @shareNotificationChannelName.
  ///
  /// In it, this message translates to:
  /// **'Note condivise'**
  String get shareNotificationChannelName;

  /// No description provided for @shareNotificationChannelDescription.
  ///
  /// In it, this message translates to:
  /// **'Avvisi quando qualcuno condivide una nota con te'**
  String get shareNotificationChannelDescription;

  /// No description provided for @shareTaskPersonalInfo.
  ///
  /// In it, this message translates to:
  /// **'I collaboratori vedono e modificano titolo, descrizione, scadenza, ripetizione, sottotask e completamento. Stella, fissato, archivio, elenco, etichette e cestino restano personali.'**
  String get shareTaskPersonalInfo;

  /// No description provided for @shareEventPersonalInfo.
  ///
  /// In it, this message translates to:
  /// **'I collaboratori vedono e modificano titolo, descrizione, data e orari, luogo, colore e ripetizione. Fissato, archivio, avvisi, etichette e cestino restano personali.'**
  String get shareEventPersonalInfo;

  /// No description provided for @navShared.
  ///
  /// In it, this message translates to:
  /// **'Condivisi'**
  String get navShared;

  /// No description provided for @sharedEmpty.
  ///
  /// In it, this message translates to:
  /// **'Niente di condiviso. Apri una nota, un task o un evento e aggiungi un collaboratore tramite email.'**
  String get sharedEmpty;

  /// No description provided for @sharedWithMeSection.
  ///
  /// In it, this message translates to:
  /// **'Condivisi con me'**
  String get sharedWithMeSection;

  /// No description provided for @sharedByMeSection.
  ///
  /// In it, this message translates to:
  /// **'Condivisi da me'**
  String get sharedByMeSection;

  /// No description provided for @cryptoSetupTitle.
  ///
  /// In it, this message translates to:
  /// **'Proteggi i tuoi dati'**
  String get cryptoSetupTitle;

  /// No description provided for @cryptoSetupBody.
  ///
  /// In it, this message translates to:
  /// **'Note, task ed eventi vengono cifrati sul tuo dispositivo prima di essere salvati: nessun altro può leggerli, nemmeno chi gestisce Taskenda. Crea una passkey: su un nuovo dispositivo li sbloccherai con l\'impronta o il blocco schermo, senza codici da ricordare. Se non riesci a crearla, potrai continuare senza cifratura.'**
  String get cryptoSetupBody;

  /// No description provided for @cryptoSetupSubmit.
  ///
  /// In it, this message translates to:
  /// **'Crea la passkey'**
  String get cryptoSetupSubmit;

  /// No description provided for @cryptoSkip.
  ///
  /// In it, this message translates to:
  /// **'Continua senza cifratura'**
  String get cryptoSkip;

  /// No description provided for @cryptoSkipTitle.
  ///
  /// In it, this message translates to:
  /// **'Continuare senza cifratura?'**
  String get cryptoSkipTitle;

  /// No description provided for @cryptoSkipBody.
  ///
  /// In it, this message translates to:
  /// **'Note, task ed eventi verranno salvati sul tuo account senza cifratura end-to-end, protetti solo dalle regole di sicurezza del database. Potrai attivare la cifratura in qualsiasi momento da Impostazioni → Sicurezza.'**
  String get cryptoSkipBody;

  /// No description provided for @cryptoSkipConfirm.
  ///
  /// In it, this message translates to:
  /// **'Continua'**
  String get cryptoSkipConfirm;

  /// No description provided for @cryptoUnlockTitle.
  ///
  /// In it, this message translates to:
  /// **'Sblocca i tuoi dati'**
  String get cryptoUnlockTitle;

  /// No description provided for @cryptoUnlockBody.
  ///
  /// In it, this message translates to:
  /// **'Usa la passkey di Taskenda, con l\'impronta o il blocco schermo, per vedere i tuoi dati su questo dispositivo.'**
  String get cryptoUnlockBody;

  /// No description provided for @cryptoUnlockSubmit.
  ///
  /// In it, this message translates to:
  /// **'Sblocca con la passkey'**
  String get cryptoUnlockSubmit;

  /// No description provided for @cryptoRememberBrowser.
  ///
  /// In it, this message translates to:
  /// **'Ricorda su questo browser'**
  String get cryptoRememberBrowser;

  /// No description provided for @cryptoRememberBrowserHint.
  ///
  /// In it, this message translates to:
  /// **'Se non lo attivi, la passkey ti verrà chiesta di nuovo quando chiudi la scheda. Non attivarlo su un computer condiviso.'**
  String get cryptoRememberBrowserHint;

  /// No description provided for @cryptoRecoverTitle.
  ///
  /// In it, this message translates to:
  /// **'Usa il codice di recupero'**
  String get cryptoRecoverTitle;

  /// No description provided for @cryptoRecoverBody.
  ///
  /// In it, this message translates to:
  /// **'Inserisci il codice di recupero che hai salvato: poi creerai una nuova passkey per sbloccare i dati con l\'impronta o il blocco schermo.'**
  String get cryptoRecoverBody;

  /// No description provided for @cryptoRecoveryKeyLabel.
  ///
  /// In it, this message translates to:
  /// **'Codice di recupero'**
  String get cryptoRecoveryKeyLabel;

  /// No description provided for @cryptoRecoveryKeyInvalid.
  ///
  /// In it, this message translates to:
  /// **'Il codice di recupero non è valido: controlla di averlo copiato per intero'**
  String get cryptoRecoveryKeyInvalid;

  /// No description provided for @cryptoRecoveryKeyWrong.
  ///
  /// In it, this message translates to:
  /// **'Questo codice di recupero non appartiene al tuo account'**
  String get cryptoRecoveryKeyWrong;

  /// No description provided for @cryptoRecoverSubmit.
  ///
  /// In it, this message translates to:
  /// **'Recupera i dati'**
  String get cryptoRecoverSubmit;

  /// No description provided for @cryptoNoRecoveryKey.
  ///
  /// In it, this message translates to:
  /// **'Non ho il codice di recupero'**
  String get cryptoNoRecoveryKey;

  /// No description provided for @cryptoResetTitle.
  ///
  /// In it, this message translates to:
  /// **'Reimpostare la cifratura?'**
  String get cryptoResetTitle;

  /// No description provided for @cryptoResetBody.
  ///
  /// In it, this message translates to:
  /// **'Senza passkey e senza codice di recupero nessuno può più leggere i tuoi dati cifrati. Reimpostando la cifratura verranno persi e potrai ricominciare con una nuova passkey.'**
  String get cryptoResetBody;

  /// No description provided for @cryptoResetConfirm.
  ///
  /// In it, this message translates to:
  /// **'Reimposta'**
  String get cryptoResetConfirm;

  /// No description provided for @cryptoRecoveryShowTitle.
  ///
  /// In it, this message translates to:
  /// **'Salva il codice di recupero'**
  String get cryptoRecoveryShowTitle;

  /// No description provided for @cryptoRecoveryShowBody.
  ///
  /// In it, this message translates to:
  /// **'Se perdi la passkey, questo è l\'unico modo per recuperare i tuoi dati. Conservalo in un posto sicuro, ad esempio un gestore di password: non lo mostreremo più.'**
  String get cryptoRecoveryShowBody;

  /// No description provided for @cryptoRecoveryCopy.
  ///
  /// In it, this message translates to:
  /// **'Copia'**
  String get cryptoRecoveryCopy;

  /// No description provided for @cryptoRecoveryCopied.
  ///
  /// In it, this message translates to:
  /// **'Codice di recupero copiato'**
  String get cryptoRecoveryCopied;

  /// No description provided for @cryptoRecoverySavedCheck.
  ///
  /// In it, this message translates to:
  /// **'Ho salvato il codice di recupero'**
  String get cryptoRecoverySavedCheck;

  /// No description provided for @cryptoContinue.
  ///
  /// In it, this message translates to:
  /// **'Continua'**
  String get cryptoContinue;

  /// No description provided for @cryptoLoadErrorTitle.
  ///
  /// In it, this message translates to:
  /// **'Impossibile verificare la cifratura'**
  String get cryptoLoadErrorTitle;

  /// No description provided for @cryptoLoadErrorBody.
  ///
  /// In it, this message translates to:
  /// **'Al primo accesso su questo dispositivo serve una connessione a internet. Controlla la connessione e riprova.'**
  String get cryptoLoadErrorBody;

  /// No description provided for @cryptoNeedsConnection.
  ///
  /// In it, this message translates to:
  /// **'Serve una connessione a internet. Controlla la connessione e riprova.'**
  String get cryptoNeedsConnection;

  /// No description provided for @cryptoLostPasskey.
  ///
  /// In it, this message translates to:
  /// **'Ho perso la passkey'**
  String get cryptoLostPasskey;

  /// No description provided for @cryptoBackToPasskey.
  ///
  /// In it, this message translates to:
  /// **'Usa la passkey'**
  String get cryptoBackToPasskey;

  /// No description provided for @cryptoPasskeyCancelled.
  ///
  /// In it, this message translates to:
  /// **'Passkey non confermata. Riprova quando vuoi.'**
  String get cryptoPasskeyCancelled;

  /// No description provided for @cryptoPasskeyUnavailable.
  ///
  /// In it, this message translates to:
  /// **'Su questo dispositivo non si può usare una passkey. Serve un blocco schermo (impronta, PIN o sequenza) e un gestore di password con le passkey, come il Gestore password di Google.'**
  String get cryptoPasskeyUnavailable;

  /// No description provided for @cryptoPasskeyNotFound.
  ///
  /// In it, this message translates to:
  /// **'Su questo dispositivo non c\'è la passkey di Taskenda. Usa il codice di recupero.'**
  String get cryptoPasskeyNotFound;

  /// No description provided for @cryptoPasskeyUnknown.
  ///
  /// In it, this message translates to:
  /// **'Questa passkey non sblocca i tuoi dati attuali (forse è di prima di una reimpostazione). Usa il codice di recupero.'**
  String get cryptoPasskeyUnknown;

  /// No description provided for @cryptoRecoveryOfferTitle.
  ///
  /// In it, this message translates to:
  /// **'Vuoi un codice di recupero?'**
  String get cryptoRecoveryOfferTitle;

  /// No description provided for @cryptoRecoveryOfferBody.
  ///
  /// In it, this message translates to:
  /// **'Se perdi la passkey, per esempio passando a un telefono con un altro account, il codice di recupero è l\'unico modo per riaprire i tuoi dati. Puoi crearlo ora o più tardi da Impostazioni > Sicurezza.'**
  String get cryptoRecoveryOfferBody;

  /// No description provided for @cryptoRecoveryOfferCreate.
  ///
  /// In it, this message translates to:
  /// **'Crea il codice di recupero'**
  String get cryptoRecoveryOfferCreate;

  /// No description provided for @cryptoRecoveryOfferLater.
  ///
  /// In it, this message translates to:
  /// **'Più tardi'**
  String get cryptoRecoveryOfferLater;

  /// No description provided for @shareErrorNoEncryption.
  ///
  /// In it, this message translates to:
  /// **'Questa persona non ha ancora attivato la cifratura. Chiedile di aggiornare Taskenda e di attivarla da Impostazioni → Sicurezza, poi riprova.'**
  String get shareErrorNoEncryption;

  /// No description provided for @settingsSecurityTitle.
  ///
  /// In it, this message translates to:
  /// **'Sicurezza'**
  String get settingsSecurityTitle;

  /// No description provided for @securityInfo.
  ///
  /// In it, this message translates to:
  /// **'Note, task ed eventi sono cifrati end-to-end: solo tu e le persone con cui li condividi potete leggerli.'**
  String get securityInfo;

  /// No description provided for @securityNewRecoveryKey.
  ///
  /// In it, this message translates to:
  /// **'Nuovo codice di recupero'**
  String get securityNewRecoveryKey;

  /// No description provided for @securityNewRecoveryKeySubtitle.
  ///
  /// In it, this message translates to:
  /// **'Confermi con la passkey; il codice di recupero attuale, se c\'è, smetterà di funzionare'**
  String get securityNewRecoveryKeySubtitle;

  /// No description provided for @securitySkippedInfo.
  ///
  /// In it, this message translates to:
  /// **'La cifratura end-to-end non è attiva: i tuoi dati sono protetti solo dalle regole di sicurezza del database. Attivala per far sì che solo tu e le persone con cui condividi possiate leggerli.'**
  String get securitySkippedInfo;

  /// No description provided for @securityEnable.
  ///
  /// In it, this message translates to:
  /// **'Attiva la cifratura'**
  String get securityEnable;

  /// No description provided for @securityEnableSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Crea una passkey con l\'impronta o il blocco schermo; i tuoi dati verranno cifrati'**
  String get securityEnableSubtitle;

  /// No description provided for @calendarParticipants.
  ///
  /// In it, this message translates to:
  /// **'Partecipanti'**
  String get calendarParticipants;

  /// No description provided for @calendarParticipantsAdd.
  ///
  /// In it, this message translates to:
  /// **'Invita tramite email'**
  String get calendarParticipantsAdd;

  /// No description provided for @sharedTextTitle.
  ///
  /// In it, this message translates to:
  /// **'Salva in Taskenda come'**
  String get sharedTextTitle;

  /// No description provided for @sharedTextAsNote.
  ///
  /// In it, this message translates to:
  /// **'Nota'**
  String get sharedTextAsNote;

  /// No description provided for @sharedIcsTitle.
  ///
  /// In it, this message translates to:
  /// **'Importa calendario'**
  String get sharedIcsTitle;

  /// No description provided for @sharedIcsMessage.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{Aggiungere al calendario 1 evento dal file ricevuto?} other{Aggiungere al calendario {count} eventi dal file ricevuto?}}'**
  String sharedIcsMessage(int count);

  /// No description provided for @sharedIcsMessageNamed.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{Aggiungere al calendario 1 evento da «{name}»?} other{Aggiungere al calendario {count} eventi da «{name}»?}}'**
  String sharedIcsMessageNamed(int count, String name);

  /// No description provided for @sharedIcsImport.
  ///
  /// In it, this message translates to:
  /// **'Importa'**
  String get sharedIcsImport;

  /// No description provided for @infoDescriptionClear.
  ///
  /// In it, this message translates to:
  /// **'Taskenda raccoglie note, liste di controllo, attività ed eventi del calendario, sincronizzati sul tuo account e disponibili su ogni dispositivo.'**
  String get infoDescriptionClear;

  /// No description provided for @infoFeatureSyncTitleClear.
  ///
  /// In it, this message translates to:
  /// **'Sincronizzazione e backup'**
  String get infoFeatureSyncTitleClear;

  /// No description provided for @infoFeatureSyncTextClear.
  ///
  /// In it, this message translates to:
  /// **'Dati sul tuo account, backup ed esportazione in PDF, TXT, JSON, CSV e HTML'**
  String get infoFeatureSyncTextClear;

  /// No description provided for @policy_section_data_text_clear.
  ///
  /// In it, this message translates to:
  /// **'• Account: l\'indirizzo email con cui ti registri; la password è gestita da Firebase Authentication e non è mai visibile allo sviluppatore. Se accedi con Google, Google condivide con Firebase nome, email, foto del profilo e identificativo del tuo account Google. Firebase registra anche la data di creazione dell\'account e dell\'ultimo accesso.\n• Contenuti: note (titolo, testo, liste di controllo, etichette, colori e stile, promemoria, collegamenti tra note, cronologia delle modifiche), task ed elenchi (sottotask, scadenze, ricorrenze, priorità), eventi del calendario (compreso il luogo) ed etichette.\n• Note audio: le registrazioni restano solo sul dispositivo; con la nota vengono sincronizzati soltanto nome, durata e percorso del file.\n• Condivisione: per permettere ad altri di condividere note, task ed eventi con te, la tua email e il tuo nome vengono salvati in un elenco consultabile solo conoscendo l\'email esatta. Quando condividi un elemento, le persone che aggiungi ne vedono il contenuto, il tuo nome e la tua email, e tu vedi i loro; pin, archivio, promemoria, avvisi ed etichette restano personali. Per avvisarti quando qualcuno condivide qualcosa con te, l\'app salva per ogni dispositivo un identificativo per le notifiche push (token di Firebase Cloud Messaging) e la lingua dell\'app; viene cancellato quando esci dall\'account su quel dispositivo.\n• Preferenze: lingua, tema, sezione iniziale, layout, ordinamenti, opzioni di note, task e calendario e orari degli avvisi vengono salvati anche sul tuo account, così li ritrovi su web e su un nuovo dispositivo dopo l\'accesso.\n• Sul dispositivo: una copia delle preferenze, la guida introduttiva e le novità già viste, le impostazioni dei backup automatici, i backup automatici, una copia dei dati per l\'uso offline, i promemoria programmati e i dati mostrati dai widget della schermata Home (titoli e anteprime di note, task e impegni). Sul web le preferenze sono salvate nel browser.'**
  String get policy_section_data_text_clear;

  /// No description provided for @policy_section_storage_text_clear.
  ///
  /// In it, this message translates to:
  /// **'Account e contenuti sono conservati su Google Firebase (Firebase Authentication e Cloud Firestore), servizi forniti da Google. I contenuti sono conservati su server nell\'Unione europea, mentre Firebase Authentication può trattare i dati anche fuori dall\'Unione europea: il trasferimento avviene con le garanzie previste dai termini di Google Firebase. I dati viaggiano cifrati e le regole di sicurezza del database fanno sì che solo il tuo account possa leggere e modificare i tuoi contenuti, oltre alle persone con cui scegli di condividere un elemento. Le notifiche di condivisione sono inviate tramite Firebase Cloud Messaging, un servizio di Google. Lo sviluppatore non consulta i tuoi contenuti e non li condivide con nessuno.\n\nMentre scrivi il luogo di un evento, il testo digitato, la lingua dell\'app e il paese impostato sul dispositivo passano dal server di Taskenda (Firebase Cloud Functions) al servizio Google Places di Google per suggerirti luoghi e indirizzi: non viene inviato nient\'altro, né la tua posizione né i dati del tuo account, e Google non riceve il tuo indirizzo IP. Se tocchi il luogo per aprirlo in Maps, la ricerca passa all\'app o al sito di Google Maps.'**
  String get policy_section_storage_text_clear;

  /// No description provided for @policy_section_retention_text_clear.
  ///
  /// In it, this message translates to:
  /// **'I tuoi dati restano finché mantieni l\'account. Gli elementi nel cestino vengono eliminati definitivamente dopo 7 giorni. Puoi eliminare l\'account e tutti i dati da Impostazioni > Account > Elimina account: vengono cancellati l\'account e i contenuti su Firebase, compresi note, task ed eventi che hai condiviso (che spariscono anche per i collaboratori) e gli identificativi per le notifiche, vieni rimosso dagli elementi che altri hanno condiviso con te, la tua email esce dall\'elenco usato per la condivisione e, su questo dispositivo, vengono cancellati i promemoria e i backup automatici. Prima puoi esportare tutto da Impostazioni > Backup e dati > Backup globale. Eventuali copie residue nei sistemi di Google vengono rimosse nei tempi previsti da Firebase. Uscire dall\'account non cancella i dati; disinstallando l\'app vengono rimossi i dati salvati sul dispositivo, comprese le note audio. Puoi anche chiedere la cancellazione scrivendo a {email}.'**
  String policy_section_retention_text_clear(String email);

  /// No description provided for @calendarsTitle.
  ///
  /// In it, this message translates to:
  /// **'Calendari'**
  String get calendarsTitle;

  /// No description provided for @calendarsEmpty.
  ///
  /// In it, this message translates to:
  /// **'Nessun calendario importato.'**
  String get calendarsEmpty;

  /// No description provided for @calendarsImportedDefaultName.
  ///
  /// In it, this message translates to:
  /// **'Calendario importato'**
  String get calendarsImportedDefaultName;

  /// No description provided for @calendarsEventCount.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =0{Nessun evento} =1{1 evento} other{{count} eventi}}'**
  String calendarsEventCount(int count);

  /// No description provided for @calendarsRemove.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi calendario'**
  String get calendarsRemove;

  /// No description provided for @calendarsRemoveTitle.
  ///
  /// In it, this message translates to:
  /// **'Rimuovere il calendario?'**
  String get calendarsRemoveTitle;

  /// No description provided for @calendarsRemoveMessage.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =0{«{name}» verrà tolto dall\'elenco dei calendari.} =1{«{name}» e il suo evento verranno eliminati definitivamente.} other{«{name}» e i suoi {count} eventi verranno eliminati definitivamente.}}'**
  String calendarsRemoveMessage(String name, int count);

  /// No description provided for @calendarsRename.
  ///
  /// In it, this message translates to:
  /// **'Rinomina'**
  String get calendarsRename;

  /// No description provided for @calendarsRenameTitle.
  ///
  /// In it, this message translates to:
  /// **'Rinomina calendario'**
  String get calendarsRenameTitle;

  /// No description provided for @calendarsNameHint.
  ///
  /// In it, this message translates to:
  /// **'Nome del calendario'**
  String get calendarsNameHint;

  /// No description provided for @calendarsOptions.
  ///
  /// In it, this message translates to:
  /// **'Opzioni del calendario'**
  String get calendarsOptions;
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
      <String>['en', 'it'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'it':
      return AppLocalizationsIt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
