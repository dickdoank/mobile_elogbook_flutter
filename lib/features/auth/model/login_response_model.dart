
import 'dart:convert';

class LoginResponseModel {
    int? status;
    String? statusMessage;
    String? accessToken;
    String? tokenType;
    int? expired;
    User? user;
    List<FcmToken>? fcmTokens;

    LoginResponseModel({
        this.status,
        this.statusMessage,
        this.accessToken,
        this.tokenType,
        this.expired,
        this.user,
        this.fcmTokens,
    });

    factory LoginResponseModel.fromRawJson(String str) =>
        LoginResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory LoginResponseModel.fromJson(Map<String, dynamic> json) =>
        LoginResponseModel(
            status: json["status"],
            statusMessage: json["statusMessage"],
            accessToken: json["access_token"],
            tokenType: json["token_type"],
            expired: json["expired"],
            user: json["user"] == null ? null : User.fromJson(json["user"]),
            fcmTokens: json["fcm_tokens"] == null
                ? []
                : List<FcmToken>.from(
                json["fcm_tokens"].map((x) => FcmToken.fromJson(x))),
        );

    Map<String, dynamic> toJson() => {
        "status": status,
        "statusMessage": statusMessage,
        "access_token": accessToken,
        "token_type": tokenType,
        "expired": expired,
        "user": user?.toJson(),
        "fcm_tokens": fcmTokens == null
            ? []
            : List<dynamic>.from(fcmTokens!.map((x) => x.toJson())),
    };
}

class User {
    String? name;
    String? username;
    String? email;
    List<Role>? roles;

    User({
        this.name,
        this.username,
        this.email,
        this.roles,
    });

    factory User.fromJson(Map<String, dynamic> json) => User(
        name: json["name"],
        username: json["username"],
        email: json["email"],
        roles: json["roles"] == null
            ? []
            : List<Role>.from(json["roles"].map((x) => Role.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "username": username,
        "email": email,
        "roles":
        roles == null ? [] : List<dynamic>.from(roles!.map((x) => x.toJson())),
    };
}

class Role {
    int? id;
    String? roleName;
    String? roleDesc;
    String? roleDefault;
    String? createdAt;
    String? updatedAt;
    RoleDetails? details;
    List<Permission>? permision; // Note: "permision" as spelled in backend!

    Role({
        this.id,
        this.roleName,
        this.roleDesc,
        this.roleDefault,
        this.createdAt,
        this.updatedAt,
        this.details,
        this.permision,
    });

    factory Role.fromJson(Map<String, dynamic> json) => Role(
        id: json["id"],
        roleName: json["role_name"],
        roleDesc: json["role_desc"],
        roleDefault: json["role_default"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        details: json["details"] == null ? null : RoleDetails.fromJson(json["details"]),
        permision: json["permision"] == null
            ? []
            : List<Permission>.from(
            json["permision"].map((x) => Permission.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "role_name": roleName,
        "role_desc": roleDesc,
        "role_default": roleDefault,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "details": details?.toJson(),
        "permision": permision == null
            ? []
            : List<dynamic>.from(permision!.map((x) => x.toJson())),
    };
}

class RoleDetails {
    int? userId;
    int? roleId;

    RoleDetails({
        this.userId,
        this.roleId,
    });

    factory RoleDetails.fromJson(Map<String, dynamic> json) => RoleDetails(
        userId: json["user_id"],
        roleId: json["role_id"],
    );

    Map<String, dynamic> toJson() => {
        "user_id": userId,
        "role_id": roleId,
    };
}

class Permission {
    int? id;
    String? permisionName;
    String? permisionDesc;
    String? createdAt;
    String? updatedAt;
    String? permisionSlug;
    String? isMenu;
    PermissionDetails? details;

    Permission({
        this.id,
        this.permisionName,
        this.permisionDesc,
        this.createdAt,
        this.updatedAt,
        this.permisionSlug,
        this.isMenu,
        this.details,
    });

    factory Permission.fromJson(Map<String, dynamic> json) => Permission(
        id: json["id"],
        permisionName: json["permision_name"],
        permisionDesc: json["permision_desc"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        permisionSlug: json["permision_slug"],
        isMenu: json["is_menu"],
        details: json["details"] == null ? null : PermissionDetails.fromJson(json["details"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "permision_name": permisionName,
        "permision_desc": permisionDesc,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "permision_slug": permisionSlug,
        "is_menu": isMenu,
        "details": details?.toJson(),
    };
}

class PermissionDetails {
    int? roleId;
    int? permisionId;

    PermissionDetails({
        this.roleId,
        this.permisionId,
    });

    factory PermissionDetails.fromJson(Map<String, dynamic> json) =>
        PermissionDetails(
            roleId: json["role_id"],
            permisionId: json["permision_id"],
        );

    Map<String, dynamic> toJson() => {
        "role_id": roleId,
        "permision_id": permisionId,
    };
}

class FcmToken {
    int? id;
    int? userId;
    String? fcmToken;
    String? createdAt;
    String? updatedAt;

    FcmToken({
        this.id,
        this.userId,
        this.fcmToken,
        this.createdAt,
        this.updatedAt,
    });

    factory FcmToken.fromJson(Map<String, dynamic> json) => FcmToken(
        id: json["id"],
        userId: json["user_id"],
        fcmToken: json["fcm_token"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "fcm_token": fcmToken,
        "created_at": createdAt,
        "updated_at": updatedAt,
    };
}
