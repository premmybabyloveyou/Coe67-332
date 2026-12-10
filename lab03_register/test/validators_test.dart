import 'package:flutter_test/flutter_test.dart';
import 'package:lab03_register/validators.dart';

void main() {
  group('validateName and validateStudentId (Step 1)', () {
    test('AC1: empty or spaces only is Required', () {
      expect(validateName(''), 'Required');
      expect(validateName('   '), 'Required');
      expect(validateName(null), 'Required');
      expect(validateStudentId(''), 'Required');
    });

    test('name: 50 characters is OK, 51 is too long', () {
      expect(validateName('a' * 50), isNull);
      expect(validateName('a' * 51), 'Max 50 characters');
      expect(validateName('  Takdanai Niyomsap  '), isNull);
    });

    test('AC3: student ID with a letter is Digits only', () {
      expect(validateStudentId('67a22382'), 'Digits only');
      expect(validateStudentId('-67122382'), 'Digits only');
    });

    test('AC3: 6 and 11 digits are rejected, 7 and 10 are OK', () {
      expect(validateStudentId('671223'), 'Must be 7–10 digits');
      expect(validateStudentId('671223822'), 'Must be 7–10 digits');
      expect(validateStudentId('67122382'), isNull);
      expect(validateStudentId('67122382322'), isNull);
    });
  });

  group('validateEmail and validateYear (Step 2)', () {
    test('AC4: e-mail needs text@text.text', () {
      expect(validateEmail(''), 'Required');
      expect(validateEmail('takdanai.ni@mail'), 'Invalid email');
      expect(validateEmail('takdanai.ni.mail.com'), 'Invalid email');
      expect(validateEmail('takdanai Niyomsap @wu.ac.th'), 'Invalid email');
      expect(validateEmail('takdanai.ni@wu.ac.th'), isNull);
    });

    test('AC5: year must be a whole number', () {
      expect(validateYear(''), 'Required');
      expect(validateYear('two'), 'Numbers only');
      expect(validateYear('2.5'), 'Numbers only');
    });

    test('AC5: 0 and 9 are rejected, 1 and 8 are OK', () {
      expect(validateYear('0'), 'Must be 1–8');
      expect(validateYear('9'), 'Must be 1–8');
      expect(validateYear('1'), isNull);
      expect(validateYear(' 8 '), isNull);
    });
  });
}