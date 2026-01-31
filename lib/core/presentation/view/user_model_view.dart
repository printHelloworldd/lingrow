import 'package:lingrow/core/domain/entity/user_entity.dart';

class UserViewModel {
  final String email;
  final String languagesFormatted;

  UserViewModel(UserEntity entity)
    : email = entity.email,
      languagesFormatted = entity.languages
          .map((e) => e.name.toUpperCase())
          .join(', ');
}
