part of 'app_user_cubit.dart';

@immutable
sealed class AppUserState {}

final class AppUserInitial extends AppUserState {} //no logged in user

final class AppUserLoggedIn extends AppUserState {
  //logged in user
  final User user;
  AppUserLoggedIn(this.user);
}
