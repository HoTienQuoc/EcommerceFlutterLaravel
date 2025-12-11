import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:rxdart/rxdart.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(RegisterInitial());

  final _firstNameController = BehaviorSubject<String>();
  final _lastNameController = BehaviorSubject<String>();
  final _emailController = BehaviorSubject<String>();
  final _phoneController = BehaviorSubject<String>();
  final _passwordController = BehaviorSubject<String>();
  final _confirmPasswordController = BehaviorSubject<String>();

  Stream<String> get firstNameStream => _firstNameController.stream;
  Stream<String> get lastNameStream => _lastNameController.stream;
  Stream<String> get emailStream => _emailController.stream;
  Stream<String> get phoneStream => _phoneController.stream;
  Stream<String> get passwordStream => _passwordController.stream;
  Stream<String> get confirmPasswordStream => _confirmPasswordController.stream;

  Stream<bool> get validateForm => Rx.combineLatest6(
    firstNameStream,
    lastNameStream,
    emailStream,
    phoneStream,
    passwordStream,
    confirmPasswordStream,
    (a, b, c, d, e, f) => true,
  );

  void register() {
    print("First name: ${_firstNameController.value}");
    print("Last name: ${_lastNameController.value}");
    print("Email: ${_emailController.value}");
    print("Phone: ${_phoneController.value}");
    print("Password: ${_passwordController.value}");
    print("Confirm Password: ${_confirmPasswordController.value}");
  }

  void changeFirstName(String firstName) {
    if (firstName.length < 2 && firstName.isNotEmpty) {
      _firstNameController.sink.addError("The first name is greater than 2");
    } else {
      _firstNameController.sink.add(firstName);
    }
  }

  void changeLastName(String lastName) {
    if (lastName.length < 2 && lastName.isNotEmpty) {
      _lastNameController.sink.addError("The last name is greater than 2");
    } else {
      _lastNameController.sink.add(lastName);
    }
  }

  void changeEmail(String email) {
    bool emailFormatValid = RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
    ).hasMatch(email);
    if (email.length < 5 && email.isNotEmpty) {
      _emailController.sink.addError("The email is greater than 5");
    } else if (!emailFormatValid) {
      _emailController.sink.addError("The email not matching");
    } else {
      _emailController.sink.add(email);
    }
  }

  void changePhone(String phone) {
    if (phone.length < 8 && phone.isNotEmpty) {
      _phoneController.sink.addError("The phone is greater than 8");
    } else {
      _phoneController.sink.add(phone);
    }
  }

  void changePassword(String password) {
    if (password.length < 6 && password.isNotEmpty) {
      _passwordController.sink.addError("The password is greater than 6");
    } else {
      _passwordController.sink.add(password);
    }
  }

  void changeConfirmPassword(String confirmPassword) {
    if (confirmPassword.length < 6 && confirmPassword.isNotEmpty) {
      _confirmPasswordController.sink.addError(
        "The confirm password is greater than 6",
      );
    } else if (confirmPassword != _passwordController.value) {
      _confirmPasswordController.sink.addError(
        "The confirm password is not same password",
      );
    } else {
      _confirmPasswordController.sink.add(confirmPassword);
    }
  }

  void dispose() {
    changeFirstName("");
    changeLastName("");
    changeEmail("");
    changePassword("");
    changeConfirmPassword("");
  }
}
