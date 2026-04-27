// ============================================================
// TOMPANGLAH — FLUTTERFLOW COMPLETE INTEGRATION
// Version 2.0 — Full stack ready
// 
// HOW TO USE EACH SECTION:
// 1. Custom Actions → paste each Dart function
// 2. Custom Widgets → paste the logo widget
// 3. App Constants → add all key-value pairs
// ============================================================

// ============================================================
// SECTION A: APP CONSTANTS
// FlutterFlow → Settings → App Constants
// ============================================================
/*
APP_NAME          = TompangLah!
APP_TAGLINE       = Along the way
PRIMARY_NAVY      = 0xFF05386B
ACCENT_RED        = 0xFFEF0608
ACCENT_GREEN      = 0xFF227837
WARM_YELLOW       = 0xFFFDE68A
BG_WARM           = 0xFFFFFBF0
FREE_BEEP_LIMIT   = 5
BALANCE_LIMIT     = 5
PLUS_PRICE_SGD    = 9.90
ALONG_WAY_METERS  = 300
ADMIN_PHONE       = +65XXXXXXXX
*/

// ============================================================
// SECTION B: CUSTOM LOGO WIDGET
// FlutterFlow → Custom Code → Custom Widgets → Add Widget
// Name: TompangLahLogo
// ============================================================
/*
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class TompangLahLogo extends StatelessWidget {
  final double size;
  final bool showTagline;
  final bool darkBackground;

  const TompangLahLogo({
    Key? key,
    this.size = 120,
    this.showTagline = true,
    this.darkBackground = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // The TompangLah car logo as SVG
        SvgPicture.string(
          _logoSvg,
          width: size,
          height: size * 0.82,
        ),
        const SizedBox(height: 8),
        // Wordmark: "Tompang" in navy/white + "Lah!" in red
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'Tompang',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w900,
                  fontSize: size * 0.22,
                  color: darkBackground ? Colors.white : const Color(0xFF05386B),
                ),
              ),
              TextSpan(
                text: 'Lah!',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w900,
                  fontSize: size * 0.22,
                  color: const Color(0xFFEF0608),
                ),
              ),
            ],
          ),
        ),
        if (showTagline) ...[
          const SizedBox(height: 4),
          // "Along the way" tagline in green script
          Text(
            '— Along the way —',
            style: TextStyle(
              fontFamily: 'Dancing Script',
              fontWeight: FontWeight.w600,
              fontSize: size * 0.11,
              color: const Color(0xFF227837),
              letterSpacing: 0.5,
            ),
          ),
        ],
      ],
    );
  }

  // The exact logo SVG matching the uploaded brand guide
  // Smiling car with red+green characters, people inside, sparkle stars
  static const String _logoSvg = '''
<svg viewBox="0 0 200 165" xmlns="http://www.w3.org/2000/svg">
  <!-- Car body -->
  <rect x="15" y="75" width="170" height="68" rx="18" fill="#05386B"/>
  <!-- Car roof -->
  <rect x="38" y="40" width="124" height="50" rx="13" fill="#05386B"/>
  <!-- Windshield -->
  <rect x="46" y="44" width="108" height="38" rx="9" fill="#7EC8E3"/>
  
  <!-- Sparkle stars above car -->
  <polygon points="82,18 85,10 88,18 96,18 90,24 92,32 85,26 78,32 80,24 74,18" fill="#EF0608"/>
  <polygon points="104,10 107,2 110,10 118,10 112,16 114,24 107,18 100,24 102,16 96,10" fill="#227837"/>
  <polygon points="122,16 125,8 128,16 136,16 130,22 132,30 125,24 118,30 120,22 114,16" fill="#227837" opacity="0.75"/>
  
  <!-- People silhouettes inside car -->
  <circle cx="74" cy="52" r="10" fill="#05386B" stroke="#7EC8E3" stroke-width="1.5"/>
  <circle cx="100" cy="49" r="11" fill="#227837" stroke="white" stroke-width="2"/>
  <circle cx="126" cy="52" r="10" fill="#05386B" stroke="#7EC8E3" stroke-width="1.5"/>
  
  <!-- Smiley face on car front - red character -->
  <ellipse cx="100" cy="97" rx="40" ry="28" fill="#EF0608"/>
  <!-- Green character overlapping -->
  <ellipse cx="100" cy="97" rx="28" ry="20" fill="#227837"/>
  <!-- White smile -->
  <path d="M78 102 Q100 118 122 102" stroke="white" stroke-width="5" fill="none" 
        stroke-linecap="round"/>
  <!-- Eyes -->
  <circle cx="84" cy="90" r="9" fill="white"/>
  <circle cx="84" cy="90" r="4.5" fill="#05386B"/>
  <circle cx="116" cy="90" r="9" fill="white"/>
  <circle cx="116" cy="90" r="4.5" fill="#05386B"/>
  <!-- Eye shine -->
  <circle cx="87" cy="87" r="2.5" fill="white"/>
  <circle cx="119" cy="87" r="2.5" fill="white"/>
  
  <!-- Wheels -->
  <circle cx="45" cy="143" r="19" fill="#0A1628"/>
  <circle cx="45" cy="143" r="12" fill="#334155"/>
  <circle cx="45" cy="143" r="5" fill="#888"/>
  <circle cx="155" cy="143" r="19" fill="#0A1628"/>
  <circle cx="155" cy="143" r="12" fill="#334155"/>
  <circle cx="155" cy="143" r="5" fill="#888"/>
  
  <!-- Headlights -->
  <rect x="17" y="86" width="22" height="14" rx="7" fill="#FFD700" opacity="0.95"/>
  <rect x="161" y="86" width="22" height="14" rx="7" fill="#FFD700" opacity="0.95"/>
</svg>
  ''';
}
*/

// ============================================================
// SECTION C: CUSTOM ACTIONS
// FlutterFlow → Custom Code → Custom Actions
// Add each one separately with the name shown
// ============================================================

// ACTION 1: matchTrips
// Calls the find_matches Supabase function
/*
// Name: matchTrips
// Return Type: JSON

import 'package:supabase_flutter/supabase_flutter.dart';

Future<dynamic> matchTrips({
  required String riderId,
  required String destination,
  required String date,
  required String byTime,
  required String homePostal,
}) async {
  try {
    final supabase = Supabase.instance.client;
    final result = await supabase.rpc('find_matches', params: {
      'p_rider_id': riderId,
      'p_destination': destination,
      'p_date': date,
      'p_by_time': byTime,
      'p_home_postal': homePostal,
    });
    return result;
  } catch (e) {
    return [];
  }
}
*/

// ACTION 2: completeTrip
/*
// Name: completeTrip
// Return Type: JSON

import 'package:supabase_flutter/supabase_flutter.dart';

Future<dynamic> completeTrip({
  required String matchId,
  required String driverId,
  required String riderId,
}) async {
  try {
    final supabase = Supabase.instance.client;
    final result = await supabase.rpc('complete_trip', params: {
      'p_match_id': matchId,
      'p_driver_id': driverId,
      'p_rider_id': riderId,
    });
    return result;
  } catch (e) {
    return {'success': false, 'error': e.toString()};
  }
}
*/

// ACTION 3: triggerSOS
/*
// Name: triggerSOS
// Return Type: JSON

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:geolocator/geolocator.dart';

Future<dynamic> triggerSOS({
  required String userId,
  String? matchId,
  String? message,
}) async {
  double? lat;
  double? lng;
  
  try {
    final pos = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
      timeLimit: const Duration(seconds: 5),
    );
    lat = pos.latitude;
    lng = pos.longitude;
  } catch (_) {}

  try {
    final supabase = Supabase.instance.client;
    final sosId = await supabase.rpc('log_sos', params: {
      'p_user_id': userId,
      'p_match_id': matchId,
      'p_latitude': lat,
      'p_longitude': lng,
      'p_message': message ?? 'SOS triggered from app',
    });
    return {
      'success': true,
      'sos_id': sosId,
      'message': 'SOS sent. Call 999 for life-threatening emergencies.',
      'emergency': {'police': '999', 'ambulance': '995'},
    };
  } catch (e) {
    return {
      'success': false,
      'error': e.toString(),
      'message': 'Call 999 directly for emergencies.',
    };
  }
}
*/

// ACTION 4: beepHome
/*
// Name: beepHome
// Return Type: JSON

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:geolocator/geolocator.dart';

Future<dynamic> beepHome({
  required String riderId,
  required String homePostal,
}) async {
  try {
    final pos = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    final supabase = Supabase.instance.client;
    final result = await supabase.rpc('beep_home', params: {
      'p_rider_id': riderId,
      'p_lat': pos.latitude,
      'p_lng': pos.longitude,
      'p_home_postal': homePostal,
    });
    return result;
  } catch (e) {
    return {'success': false, 'error': e.toString()};
  }
}
*/

// ACTION 5: getUserBalance
/*
// Name: getUserBalance
// Return Type: Integer

import 'package:supabase_flutter/supabase_flutter.dart';

Future<int> getUserBalance({required String userId}) async {
  try {
    final supabase = Supabase.instance.client;
    final result = await supabase.rpc('get_user_balance', params: {
      'p_user_id': userId,
    });
    return result as int? ?? 0;
  } catch (e) {
    return 0;
  }
}
*/

// ACTION 6: checkCanAct
/*
// Name: checkCanAct
// Return Type: Boolean

import 'package:supabase_flutter/supabase_flutter.dart';

Future<bool> checkCanAct({
  required String userId,
  required String action, // 'drive' or 'ride'
}) async {
  try {
    final supabase = Supabase.instance.client;
    final result = await supabase.rpc('can_user_act', params: {
      'p_user_id': userId,
      'p_action': action,
    });
    return result as bool? ?? false;
  } catch (e) {
    return false;
  }
}
*/

// ACTION 7: voiceActivation
/*
// Name: voiceActivation
// Return Type: JSON
// Packages needed: speech_to_text: ^6.3.0

import 'package:speech_to_text/speech_to_text.dart';

// Voice command triggers in all 4 languages
const _beepTriggers = [
  'going home', 'need a ride home', 'heading home',
  'nak balik', 'pulang', 'balik rumah',
  '回家', '要回家',
  'வீடு செல்', 'வீட்டிற்கு',
];

const _offerTriggers = [
  'heading to', 'going to', 'driving to',
  'pergi ke', 'menuju ke',
  '去', '前往',
  'செல்கிறேன்',
];

Future<dynamic> voiceActivation({required String language}) async {
  final stt = SpeechToText();
  final available = await stt.initialize();
  if (!available) return {'action': 'none', 'error': 'Microphone unavailable'};

  String recognized = '';
  await stt.listen(
    onResult: (r) => recognized = r.recognizedWords.toLowerCase(),
    localeId: language == 'zh' ? 'zh-CN'
            : language == 'ta' ? 'ta-IN'
            : language == 'ms' ? 'ms-MY' : 'en-SG',
    listenFor: const Duration(seconds: 8),
    pauseFor: const Duration(seconds: 3),
  );
  await Future.delayed(const Duration(seconds: 4));
  await stt.stop();

  final isBeep  = _beepTriggers.any((t) => recognized.contains(t));
  final isOffer = _offerTriggers.any((t) => recognized.contains(t));

  // Extract destination from "heading to X"
  String? destination;
  for (final trigger in _offerTriggers) {
    final idx = recognized.indexOf(trigger);
    if (idx != -1) {
      destination = recognized.substring(idx + trigger.length).trim();
      break;
    }
  }

  return {
    'action': isBeep ? 'beep_home' : isOffer ? 'trip_offer' : 'none',
    'recognized': recognized,
    'destination': destination,
  };
}
*/

// ACTION 8: setupNotifications
/*
// Name: setupNotifications
// Return Type: Void
// Packages needed: firebase_messaging: ^14.7.9

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> setupNotifications({required String userId}) async {
  final messaging = FirebaseMessaging.instance;
  final settings = await messaging.requestPermission(alert: true, badge: true, sound: true);
  if (settings.authorizationStatus == AuthorizationStatus.authorized) {
    final token = await messaging.getToken();
    if (token != null) {
      await Supabase.instance.client
          .from('users')
          .update({'fcm_token': token, 'last_seen_at': DateTime.now().toIso8601String()})
          .eq('id', userId);
    }
    // Keep token fresh
    FirebaseMessaging.instance.onTokenRefresh.listen((newToken) {
      Supabase.instance.client.from('users')
          .update({'fcm_token': newToken}).eq('id', userId);
    });
  }
}
*/

// ============================================================
// SECTION D: FLUTTERFLOW PAGE MAP
// Create these pages in FlutterFlow matching the prototype
// ============================================================
/*
PAGE                ROUTE          AUTH REQUIRED   NOTES
SplashPage          /              No              Show logo + Get Started
StoriesPage         /stories       No              4 auto-advancing story cards
LanguagePage        /language      No              EN / MS / ZH / TA selector
OTPPage             /otp           No              Supabase phone auth
IdentityPage        /identity      Yes (pending)   Name, licence, vehicle
NeighbourhoodPage   /neighbourhood Yes (pending)   Postal code + destinations
PreferencesPage     /prefs         Yes (pending)   Ride style preferences
HomePage            /home          Yes (verified)  Dashboard + balance + quick actions
SearchPage          /search        Yes (verified)  Find ride — 3 matches
OfferPage           /offer         Yes (verified)  Post a trip
MatchPage           /match/:id     Yes (verified)  Confirm match
LiveTripPage        /live/:id      Yes (verified)  Active trip + SOS button
CompletePage        /complete/:id  Yes (verified)  Rate + confirm
BeepPage            /beep          Yes (verified)  Beep Home broadcast
BalancePage         /balance       Yes (verified)  ±5 ledger history
ProfilePage         /profile       Yes (verified)  Trust signals + settings
AdminPage           /admin         Admin only      Owner dashboard
*/

// ============================================================
// SECTION E: SUPABASE TABLES USED PER PAGE
// Use these to set up your FlutterFlow data bindings
// ============================================================
/*
PAGE              READ FROM                    WRITE TO
HomePage          users, matches, trip_offers  users (last_seen)
SearchPage        trip_offers, users, vehicles matches, ride_requests
OfferPage         vehicles, home_postal_codes  trip_offers
MatchPage         matches, users, vehicles     matches
LiveTripPage      matches, trip_offers         trip_events, matches
CompletePage      matches                      ratings, balance_ledger*
BeepPage          ride_requests, trip_offers   ride_requests
BalancePage       balance_ledger, matches      —
ProfilePage       users, vehicles, ratings     users, vehicles

*balance_ledger updated via complete_trip() function, not directly
*/
