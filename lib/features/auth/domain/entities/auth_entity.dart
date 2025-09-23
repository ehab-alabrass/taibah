  class AuthEntity {
    bool? success;
    DataEntity? data;
    String? message;

    AuthEntity({
      this.success,
      this.data,
      this.message,
    });
  }
  class DataEntity {
    UserEntity? user;
    String? token;

    DataEntity({
      this.user,
      this.token,
    });

  }


  class UserEntity {
    String? firstName;
    String? lastName;
    String? email;
    String? role;
    String? phoneNumber;
    DateTime? updatedAt;
    DateTime? createdAt;
    int? id;

    UserEntity({
      this.firstName,
      this.lastName,
      this.email,
      this.role,
      this.phoneNumber,
      this.updatedAt,
      this.createdAt,
      this.id,
    });
  }