import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProfile {
  final String name;
  final String username;
  final String email;

  const UserProfile({
    required this.name,
    required this.username,
    required this.email,
  });

  factory UserProfile.fromMap(Map<String, dynamic> item) {
    return UserProfile(
      name: item['name'] as String? ?? 'Pengguna Curug',
      username: item['username'] as String? ?? 'curug_user',
      email: item['email'] as String? ?? 'pengguna@curugcikaso.id',
    );
  }
}

class _AuthKeys {
  static const String loggedIn = 'auth_logged_in';
  static const String currentUser = 'auth_current_user';
  static const String accounts = 'auth_accounts';
  static const String name = 'auth_name';
  static const String username = 'auth_username';
  static const String email = 'auth_email';
  static const String password = 'auth_password';
  static const String favoriteSpot = 'auth_favorite_spot';
  static const String totalPoints = 'auth_total_points';
  static const String quizPoints = 'auth_quiz_points';
  static const String galleryPoints = 'auth_gallery_points';
  static const String streak = 'auth_streak';
}

class AuthService {
  static Future<SharedPreferences> _prefs() => SharedPreferences.getInstance();
  static final ValueNotifier<int> accountChangeNotifier = ValueNotifier<int>(0);

  static Future<List<Map<String, dynamic>>> _loadAccounts(
      SharedPreferences prefs) async {
    final jsonString = prefs.getString(_AuthKeys.accounts);
    if (jsonString == null || jsonString.isEmpty) {
      return [];
    }
    final data = json.decode(jsonString) as List<dynamic>;
    return data.map((item) => Map<String, dynamic>.from(item as Map)).toList();
  }

  static Future<void> _saveAccounts(
      SharedPreferences prefs, List<Map<String, dynamic>> accounts) async {
    await prefs.setString(_AuthKeys.accounts, json.encode(accounts));
  }

  static Future<Map<String, dynamic>?> _currentAccount(
      SharedPreferences prefs) async {
    final currentUsername = prefs.getString(_AuthKeys.currentUser);
    if (currentUsername == null || currentUsername.isEmpty) {
      final storedUsername = prefs.getString(_AuthKeys.username);
      final storedEmail = prefs.getString(_AuthKeys.email);
      final storedPassword = prefs.getString(_AuthKeys.password);
      if (storedUsername != null && storedPassword != null) {
        return {
          'name': prefs.getString(_AuthKeys.name) ?? 'Pengguna Curug',
          'username': storedUsername,
          'email': storedEmail ?? '',
          'password': storedPassword,
          'favoriteSpot': prefs.getString(_AuthKeys.favoriteSpot) ?? '',
          'totalPoints': prefs.getInt(_AuthKeys.totalPoints) ?? 0,
          'quizPoints': prefs.getInt(_AuthKeys.quizPoints) ?? 0,
          'galleryPoints': prefs.getInt(_AuthKeys.galleryPoints) ?? 0,
          'streak': prefs.getInt(_AuthKeys.streak) ?? 0,
        };
      }
      return null;
    }
    final accounts = await _loadAccounts(prefs);
    return accounts.firstWhere(
      (account) => account['username'] == currentUsername,
      orElse: () => {},
    );
  }

  static Future<void> _saveCurrentAccount(
      SharedPreferences prefs, Map<String, dynamic> account) async {
    final accounts = await _loadAccounts(prefs);
    final index = accounts.indexWhere(
      (item) => item['username'] == account['username'],
    );
    if (index >= 0) {
      accounts[index] = account;
    } else {
      accounts.add(account);
    }
    await _saveAccounts(prefs, accounts);
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await _prefs();
    return prefs.getBool(_AuthKeys.loggedIn) ?? false;
  }

  static Future<UserProfile?> getCurrentUser() async {
    final prefs = await _prefs();
    if (!(prefs.getBool(_AuthKeys.loggedIn) ?? false)) {
      return null;
    }
    final account = await _currentAccount(prefs);
    if (account == null || account.isEmpty) return null;
    return UserProfile.fromMap(account);
  }

  static Future<bool> login(String usernameOrEmail, String password) async {
    final prefs = await _prefs();
    final accounts = await _loadAccounts(prefs);
    final matchedAccount = accounts.firstWhere(
      (account) =>
          (account['username'] == usernameOrEmail ||
              account['email'] == usernameOrEmail) &&
          account['password'] == password,
      orElse: () => {},
    );
    if (matchedAccount.isEmpty) return false;
    await prefs.setBool(_AuthKeys.loggedIn, true);
    await prefs.setString(_AuthKeys.currentUser, matchedAccount['username']);
    accountChangeNotifier.value++;
    return true;
  }

  static Future<void> register({
    required String name,
    required String username,
    required String email,
    required String password,
  }) async {
    final prefs = await _prefs();
    final accounts = await _loadAccounts(prefs);
    final exists = accounts.any((account) =>
        account['username'] == username || account['email'] == email);
    if (exists) {
      throw Exception('Username atau email sudah terdaftar');
    }

    final newAccount = {
      'name': name,
      'username': username,
      'email': email,
      'password': password,
      'favoriteSpot': '',
      'totalPoints': 0,
      'quizPoints': 0,
      'galleryPoints': 0,
      'streak': 0,
    };
    accounts.add(newAccount);
    await _saveAccounts(prefs, accounts);

    await prefs.setBool(_AuthKeys.loggedIn, true);
    await prefs.setString(_AuthKeys.currentUser, username);
    accountChangeNotifier.value++;
  }

  static Future<void> logout() async {
    final prefs = await _prefs();
    await prefs.setBool(_AuthKeys.loggedIn, false);
    await prefs.remove(_AuthKeys.currentUser);
    accountChangeNotifier.value++;
  }

  static Future<int> getTotalPoints() async {
    final prefs = await _prefs();
    final current = await _currentAccount(prefs);
    if (current != null && current.isNotEmpty) {
      return current['totalPoints'] as int? ?? 0;
    }
    return 0;
  }

  static Future<String> getUserLevel() async {
    final points = await getTotalPoints();
    return _levelFromPoints(points);
  }

  static String _levelFromPoints(int points) {
    if (points >= 1000) return 'Penjelajah Legendaris';
    if (points >= 500) return 'Penjelajah Ahli';
    if (points >= 250) return 'Penjelajah Berani';
    if (points >= 100) return 'Penjelajah Muda';
    return 'Penjelajah Pemula';
  }

  static Future<int> getQuizPoints() async {
    final prefs = await _prefs();
    final current = await _currentAccount(prefs);
    if (current != null && current.isNotEmpty) {
      return current['quizPoints'] as int? ?? 0;
    }
    return 0;
  }

  static Future<String> getFavoriteSpot() async {
    final prefs = await _prefs();
    final current = await _currentAccount(prefs);
    if (current != null && current.isNotEmpty) {
      return current['favoriteSpot'] as String? ?? '';
    }
    return '';
  }

  static Future<int> getGalleryPoints() async {
    final prefs = await _prefs();
    final current = await _currentAccount(prefs);
    if (current != null && current.isNotEmpty) {
      return current['galleryPoints'] as int? ?? 0;
    }
    return 0;
  }

  static Future<void> addTotalPoints(int value) async {
    final prefs = await _prefs();
    final current = await _currentAccount(prefs);
    if (current != null && current.isNotEmpty) {
      current['totalPoints'] = (current['totalPoints'] as int? ?? 0) + value;
      await _saveCurrentAccount(prefs, current);
      accountChangeNotifier.value++;
      return;
    }
  }

  static Future<void> addQuizPoints(int value) async {
    final prefs = await _prefs();
    final current = await _currentAccount(prefs);
    if (current != null && current.isNotEmpty) {
      current['quizPoints'] = (current['quizPoints'] as int? ?? 0) + value;
      await _saveCurrentAccount(prefs, current);
      await addTotalPoints(value);
      accountChangeNotifier.value++;
    }
  }

  static Future<void> addGalleryPoints(int value) async {
    final prefs = await _prefs();
    final current = await _currentAccount(prefs);
    if (current != null && current.isNotEmpty) {
      current['galleryPoints'] =
          (current['galleryPoints'] as int? ?? 0) + value;
      await _saveCurrentAccount(prefs, current);
      await addTotalPoints(value);
      accountChangeNotifier.value++;
    }
  }

  static Future<void> setFavoriteSpot(String value) async {
    final prefs = await _prefs();
    final current = await _currentAccount(prefs);
    if (current != null && current.isNotEmpty) {
      current['favoriteSpot'] = value;
      await _saveCurrentAccount(prefs, current);
      accountChangeNotifier.value++;
    }
  }
}
