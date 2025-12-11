import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:rxdart/rxdart.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  final _emailController = BehaviorSubject<String>();
  final _passwordController = BehaviorSubject<String>();

  Stream<String> get emailStream => _emailController.stream;
  Stream<String> get passwordStream => _passwordController.stream;

  void changeEmail(String email) {
    if (email.length < 3 && email.isNotEmpty) {
      _emailController.sink.addError("The email length must be greater than 6");
    } else {
      _emailController.sink.add(email);
    }
  }

  void changePassword(String password) {
    if (password.length < 3 && password.isNotEmpty) {
      _passwordController.sink.addError(
        "The password length must be greater than 6",
      );
    } else {
      _passwordController.sink.add(password);
    }
  }

  Stream<bool> get validateForm =>
      Rx.combineLatest2(emailStream, passwordStream, (a, b) => true);

  void dispose() {
    // WHEN WE GO TO ANOTHER SCREEN
    changeEmail('');
    changePassword('');
  }

  void login() {
    print("Email: ${_emailController.value}");
    print("Password: ${_passwordController.value}");
  }
}
