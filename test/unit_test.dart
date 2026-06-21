import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/utils/validators.dart';

void main() {
  group('Validators Test', () {
    
    // Test 1: Email Validation
    test('validateEmail returns null for valid email', () {
      final result = Validators.validateEmail('test@example.com');
      expect(result, null);
    });

    test('validateEmail returns error for invalid email', () {
      final result = Validators.validateEmail('invalid-email');
      expect(result, 'Enter a valid email address');
    });

    test('validateEmail returns error for empty email', () {
      final result = Validators.validateEmail('');
      expect(result, 'Email is required');
    });

    // Test 2: Password Validation
    test('validatePassword returns null for valid password', () {
      final result = Validators.validatePassword('password123');
      expect(result, null);
    });

    test('validatePassword returns error for short password', () {
      final result = Validators.validatePassword('123');
      expect(result, 'Password must be at least 6 characters');
    });

    // Test 3: Username Validation
    test('validateUsername returns error for empty username', () {
      final result = Validators.validateUsername('');
      expect(result, 'Username is required');
    });
  });
}
