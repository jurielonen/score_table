import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'intl_strings_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of IntlStrings
/// returned by `IntlStrings.of(context)`.
///
/// Applications need to include `IntlStrings.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'i18n/intl_strings.dart';
///
/// return MaterialApp(
///   localizationsDelegates: IntlStrings.localizationsDelegates,
///   supportedLocales: IntlStrings.supportedLocales,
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
/// be consistent with the languages listed in the IntlStrings.supportedLocales
/// property.
abstract class IntlStrings {
  IntlStrings(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static IntlStrings of(BuildContext context) {
    return Localizations.of<IntlStrings>(context, IntlStrings)!;
  }

  static const LocalizationsDelegate<IntlStrings> delegate =
      _IntlStringsDelegate();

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
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Score table'**
  String get appName;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Matches'**
  String get homeTitle;

  /// No description provided for @currentMatch.
  ///
  /// In en, this message translates to:
  /// **'Current Match'**
  String get currentMatch;

  /// No description provided for @noCurrentMatch.
  ///
  /// In en, this message translates to:
  /// **'No current match'**
  String get noCurrentMatch;

  /// No description provided for @recentMatches.
  ///
  /// In en, this message translates to:
  /// **'Recent Matches'**
  String get recentMatches;

  /// No description provided for @noRecentMatches.
  ///
  /// In en, this message translates to:
  /// **'No recent matches'**
  String get noRecentMatches;

  /// No description provided for @versus.
  ///
  /// In en, this message translates to:
  /// **'{team1} vs. {team2}'**
  String versus(String team1, String team2);

  /// No description provided for @matchDate.
  ///
  /// In en, this message translates to:
  /// **'{date}'**
  String matchDate(DateTime date);

  /// No description provided for @startNewMatchButton.
  ///
  /// In en, this message translates to:
  /// **'Start New Match'**
  String get startNewMatchButton;

  /// No description provided for @errorOccurred.
  ///
  /// In en, this message translates to:
  /// **'An error occurred'**
  String get errorOccurred;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @newMatchTitle.
  ///
  /// In en, this message translates to:
  /// **'New Match'**
  String get newMatchTitle;

  /// No description provided for @newMatchSportTitle.
  ///
  /// In en, this message translates to:
  /// **'Sport'**
  String get newMatchSportTitle;

  /// No description provided for @newMatchTypeTitle.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get newMatchTypeTitle;

  /// No description provided for @newMatchPlayers.
  ///
  /// In en, this message translates to:
  /// **'Players'**
  String get newMatchPlayers;

  /// No description provided for @newMatchPointCountTitle.
  ///
  /// In en, this message translates to:
  /// **'Point count'**
  String get newMatchPointCountTitle;

  /// No description provided for @newMatchStartMatchButton.
  ///
  /// In en, this message translates to:
  /// **'Start Match'**
  String get newMatchStartMatchButton;

  /// No description provided for @padel.
  ///
  /// In en, this message translates to:
  /// **'Padel'**
  String get padel;

  /// No description provided for @tennis.
  ///
  /// In en, this message translates to:
  /// **'Tennis'**
  String get tennis;

  /// No description provided for @badminton.
  ///
  /// In en, this message translates to:
  /// **'Badminton'**
  String get badminton;

  /// No description provided for @singles.
  ///
  /// In en, this message translates to:
  /// **'Singles'**
  String get singles;

  /// No description provided for @doubles.
  ///
  /// In en, this message translates to:
  /// **'Doubles'**
  String get doubles;

  /// No description provided for @team1.
  ///
  /// In en, this message translates to:
  /// **'Team 1'**
  String get team1;

  /// No description provided for @team2.
  ///
  /// In en, this message translates to:
  /// **'Team 2'**
  String get team2;

  /// No description provided for @player1.
  ///
  /// In en, this message translates to:
  /// **'Player 1'**
  String get player1;

  /// No description provided for @player2.
  ///
  /// In en, this message translates to:
  /// **'Player 2'**
  String get player2;

  /// No description provided for @player3.
  ///
  /// In en, this message translates to:
  /// **'Player 3'**
  String get player3;

  /// No description provided for @player4.
  ///
  /// In en, this message translates to:
  /// **'Player 4'**
  String get player4;

  /// No description provided for @newMatchBackendError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while creating the match. Please try again later.'**
  String get newMatchBackendError;

  /// No description provided for @matchTitle.
  ///
  /// In en, this message translates to:
  /// **'Match'**
  String get matchTitle;

  /// No description provided for @matchErrorLoading.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while loading the match. Please try again later.'**
  String get matchErrorLoading;

  /// No description provided for @matchDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Match Details'**
  String get matchDetailsTitle;

  /// No description provided for @currentGame.
  ///
  /// In en, this message translates to:
  /// **'Current Game'**
  String get currentGame;

  /// No description provided for @score.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get score;

  /// No description provided for @matchPointButton.
  ///
  /// In en, this message translates to:
  /// **'{teamName} point'**
  String matchPointButton(String teamName);

  /// No description provided for @matchUndoLastPointButton.
  ///
  /// In en, this message translates to:
  /// **'Undo last point'**
  String get matchUndoLastPointButton;

  /// No description provided for @currentSet.
  ///
  /// In en, this message translates to:
  /// **'Current Set'**
  String get currentSet;

  /// No description provided for @sets.
  ///
  /// In en, this message translates to:
  /// **'Sets'**
  String get sets;

  /// No description provided for @americano.
  ///
  /// In en, this message translates to:
  /// **'Americano'**
  String get americano;

  /// No description provided for @points.
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get points;

  /// No description provided for @setNumber.
  ///
  /// In en, this message translates to:
  /// **'Set {number}'**
  String setNumber(int number);

  /// No description provided for @gameNumber.
  ///
  /// In en, this message translates to:
  /// **'Game {number}'**
  String gameNumber(int number);

  /// No description provided for @noCurrentScores.
  ///
  /// In en, this message translates to:
  /// **'No active scores'**
  String get noCurrentScores;

  /// No description provided for @newMatchNumberOfGamesTitle.
  ///
  /// In en, this message translates to:
  /// **'Number of Games'**
  String get newMatchNumberOfGamesTitle;

  /// No description provided for @newMatchPointsPerGameTitle.
  ///
  /// In en, this message translates to:
  /// **'Points per Game'**
  String get newMatchPointsPerGameTitle;

  /// No description provided for @newMatchNumberOfSetsTitle.
  ///
  /// In en, this message translates to:
  /// **'Number of Sets'**
  String get newMatchNumberOfSetsTitle;

  /// No description provided for @newMatchGamesPerSetTitle.
  ///
  /// In en, this message translates to:
  /// **'Games per Set'**
  String get newMatchGamesPerSetTitle;

  /// No description provided for @newMatchFinalSetTiebreakTitle.
  ///
  /// In en, this message translates to:
  /// **'Final Set Tiebreak'**
  String get newMatchFinalSetTiebreakTitle;

  /// No description provided for @newMatchTiebreakPointsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tiebreak Points'**
  String get newMatchTiebreakPointsTitle;

  /// No description provided for @newMatchGoldenPointTitle.
  ///
  /// In en, this message translates to:
  /// **'Golden Point'**
  String get newMatchGoldenPointTitle;
}

class _IntlStringsDelegate extends LocalizationsDelegate<IntlStrings> {
  const _IntlStringsDelegate();

  @override
  Future<IntlStrings> load(Locale locale) {
    return SynchronousFuture<IntlStrings>(lookupIntlStrings(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_IntlStringsDelegate old) => false;
}

IntlStrings lookupIntlStrings(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return IntlStringsEn();
  }

  throw FlutterError(
      'IntlStrings.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
