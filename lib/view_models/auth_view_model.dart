import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_1/services/auth_service.dart';
import 'package:flutter_application_1/services/firestore_service.dart';
import 'package:flutter_application_1/models/user_model.dart';

import 'dart:async';

class AuthViewModel extends ChangeNotifier {
  final AuthService _authService = AuthService();
  final FirestoreService _firestoreService = FirestoreService();

  User? _user;
  User? get user => _user;
  
  UserModel? _userModel;
  UserModel? get userModel => _userModel;
  
  StreamSubscription<UserModel?>? _userSubscription;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  AuthViewModel() {
    debugPrint('AuthViewModel initialized');
    _authService.authStateChanges.listen((User? user) {
      debugPrint('Auth state changed: ${user?.uid}');
      _user = user;
      if (user != null) {
        _subscribeToUser(user.uid);
      } else {
        _userSubscription?.cancel();
        _userModel = null;
        notifyListeners();
      }
      notifyListeners();
    });
  }
  
  @override
  void dispose() {
    _userSubscription?.cancel();
    super.dispose();
  }

  void _subscribeToUser(String uid) {
    _userSubscription?.cancel();
    _userSubscription = _firestoreService.getUserStream(uid).listen((userModel) {
      _userModel = userModel;
      notifyListeners();
    });
  }

  Future<bool> signIn(String email, String password) async {
    _setLoading(true);
    _errorMessage = null;
    try {
      await _authService.signIn(email, password);
      _setLoading(false);
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _setLoading(false);
      return false;
    }
  }

  Future<bool> signUp(String email, String password) async {
    _setLoading(true);
    _errorMessage = null;
    try {
      User? user = await _authService.signUp(email, password);
      if (user != null) {
        UserModel newUser = UserModel(
          uid: user.uid,
          email: email,
          fullName: email.split('@')[0], // Default from email
          position: 'Player',
          playerNumber: '',
          skillLevel: 'Beginner',
        );
        await _firestoreService.saveUser(newUser);
      }
      _setLoading(false);
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _setLoading(false);
      return false;
    }
  }

  Future<bool> signInWithGoogle() async {
    _setLoading(true);
    _errorMessage = null;
    try {
      User? user = await _authService.signInWithGoogle();
      if (user != null) {
        UserModel? existingUser = await _firestoreService.getUser(user.uid);
        if (existingUser == null) {
          UserModel newUser = UserModel(
            uid: user.uid,
            email: user.email ?? '',
            fullName: user.displayName ?? user.email?.split('@')[0] ?? 'User',
            position: 'Player',
            playerNumber: '',
            skillLevel: 'Beginner',
          );
          await _firestoreService.saveUser(newUser);
        }
        _setLoading(false);
        return true;
      }
      _setLoading(false);
      return false;
    } catch (e) {
      _errorMessage = e.toString();
      _setLoading(false);
      return false;
    }
  }

  Future<void> signOut() async {
    await _authService.signOut();
  }

  Future<void> updateDisplayName(String newName) async {
    if (_user != null) {
      await _user!.updateDisplayName(newName);
      await _user!.reload();
      _user = _authService.currentUser;
      
      UserModel updatedUser = UserModel(
        uid: _user!.uid, 
        email: _user!.email!, 
        fullName: newName,
        position: _userModel?.position ?? 'Player',
        playerNumber: _userModel?.playerNumber ?? '',
        skillLevel: _userModel?.skillLevel ?? 'Beginner',
        phoneNumber: _userModel?.phoneNumber ?? '',
        skillProgress: _userModel?.skillProgress ?? {},
        achievements: _userModel?.achievements ?? [],
        milestones: _userModel?.milestones ?? [],
        totalMinutes: _userModel?.totalMinutes ?? 0,
        sessionsCount: _userModel?.sessionsCount ?? 0,
        userLevel: _userModel?.userLevel ?? 1,
        lastTrainingDate: _userModel?.lastTrainingDate,
      );
      await _firestoreService.saveUser(updatedUser);
      
      notifyListeners();
    }
  }

  Future<void> completeProfileSetup({
    required String fullName,
    required String position,
    required String playerNumber,
    required String skillLevel,
    required String phoneNumber,
  }) async {
    if (_user == null) return;
    
    _setLoading(true);
    try {
      // Create updated user model 
      // Preserve ALL existing data including progress and stats
      UserModel userModel = UserModel(
        uid: _user!.uid,
        email: _user!.email!,
        fullName: fullName,
        position: position,
        playerNumber: playerNumber,
        skillLevel: skillLevel,
        phoneNumber: phoneNumber,
        skillProgress: _userModel?.skillProgress ?? {},
        achievements: _userModel?.achievements ?? [],
        milestones: _userModel?.milestones ?? [],
        totalMinutes: _userModel?.totalMinutes ?? 0,
        sessionsCount: _userModel?.sessionsCount ?? 0,
        userLevel: _userModel?.userLevel ?? 1,
        lastTrainingDate: _userModel?.lastTrainingDate,
      );

      await _firestoreService.saveUser(userModel);
      await _user!.updateDisplayName(fullName); 
      
      // Update local state immediately (though stream will also update it)
      _userModel = userModel;
      notifyListeners();
      
      _setLoading(false);
    } catch (e) {
      _errorMessage = e.toString();
      _setLoading(false);
      rethrow;
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
