-- =============================================
-- USERS
-- =============================================
CREATE TABLE dbo.Users
(
    Id INT IDENTITY(1,1) NOT NULL,

    FirstName NVARCHAR(100) NULL,
    LastName NVARCHAR(100) NULL,
    DOB DATE NULL,

    Pincode NVARCHAR(20) NULL,
    City NVARCHAR(100) NULL,
    State NVARCHAR(100) NULL,
    Country NVARCHAR(100) NULL,

    IsActive BIT NULL,
    IsDeleted BIT NULL,

    CreatedDate DATETIME2(7) NULL,
    UpdatedDate DATETIME2(7) NULL,

    RowVersion ROWVERSION,

    CONSTRAINT PK_Users
        PRIMARY KEY(Id)
);
GO

-- =============================================
-- LOGIN (LOCAL LOGIN)
-- =============================================
CREATE TABLE dbo.Login
(
    Id INT IDENTITY(1,1) NOT NULL,

    UserId INT NULL,

    MobileNumber NVARCHAR(20) NULL,
    Email NVARCHAR(255) NULL,

    PasswordHash NVARCHAR(500) NULL,

    EmailVerified BIT NULL,
    MobileVerified BIT NULL,

    LastLogin DATETIME2(7) NULL,

    FailedLoginAttempts INT NULL,
    LockoutEnd DATETIME2(7) NULL,

    IsActive BIT NULL,
    IsDeleted BIT NULL,

    CreatedDate DATETIME2(7) NULL,
    UpdatedDate DATETIME2(7) NULL,

    CONSTRAINT PK_Login
        PRIMARY KEY(Id),

    CONSTRAINT FK_Login_User
        FOREIGN KEY(UserId)
        REFERENCES dbo.Users(Id)
);
GO
CREATE TABLE dbo.ExternalLogins
(
    Id INT IDENTITY(1,1) NOT NULL,

    UserId INT NULL,

    Provider NVARCHAR(50) NULL,

    ProviderUserId NVARCHAR(255) NULL,

    Email NVARCHAR(255) NULL,

    DisplayName NVARCHAR(255) NULL,

    ProfilePictureUrl NVARCHAR(1000) NULL,

    CreatedDate DATETIME2 NULL,

    LastLogin DATETIME2 NULL,

    IsActive BIT NULL,

    CONSTRAINT PK_ExternalLogins
        PRIMARY KEY(Id),

    CONSTRAINT FK_ExternalLogins_Users
        FOREIGN KEY(UserId)
        REFERENCES dbo.Users(Id)
);
GO
-- =============================================
-- OTP
-- =============================================
CREATE TABLE dbo.OTP
(
    Id INT IDENTITY(1,1) NOT NULL,

    LoginId INT NULL,

    OTP NVARCHAR(10) NULL,

    GeneratedTimestamp DATETIME2(7) NULL,

    ExpirationTimestamp DATETIME2(7) NULL,

    DeviceName NVARCHAR(255) NULL,

    IsUsed BIT NULL,

    CreatedDate DATETIME2(7) NULL,

    CONSTRAINT PK_OTP
        PRIMARY KEY(Id),

    CONSTRAINT FK_OTP_Login
        FOREIGN KEY(LoginId)
        REFERENCES dbo.Login(Id)
);
GO

-- =============================================
-- TOKENS
-- =============================================
CREATE TABLE dbo.Tokens
(
    Id INT IDENTITY(1,1) NOT NULL,

    LoginId INT NULL,

    Device NVARCHAR(255) NULL,

    Token NVARCHAR(MAX) NULL,

    RefreshToken NVARCHAR(MAX) NULL,

    CreatedAt DATETIME2(7) NULL,

    ExpiresAt DATETIME2(7) NULL,

    LastUsed DATETIME2(7) NULL,

    IsRevoked BIT NULL,

    RevokedDate DATETIME2(7) NULL,

    CreatedDate DATETIME2(7) NULL,

    CONSTRAINT PK_Tokens
        PRIMARY KEY(Id),

    CONSTRAINT FK_Tokens_Login
        FOREIGN KEY(LoginId)
        REFERENCES dbo.Login(Id)
);
GO

-- =============================================
-- LOGS
-- =============================================
CREATE TABLE dbo.Logs
(
    LogId INT IDENTITY(1,1) NOT NULL,

    UserId INT NULL,

    Description NVARCHAR(MAX) NULL,

    LogType NVARCHAR(100) NULL,

    CreatedDate DATETIME2(7) NULL,

    CONSTRAINT PK_Logs
        PRIMARY KEY(LogId),

    CONSTRAINT FK_Logs_User
        FOREIGN KEY(UserId)
        REFERENCES dbo.Users(Id)
);
GO

------------------------
--Indexes
------------------------
CREATE UNIQUE INDEX UX_Login_Email
ON dbo.Login(Email)
WHERE Email IS NOT NULL;

CREATE UNIQUE INDEX UX_Login_Mobile
ON dbo.Login(MobileNumber)
WHERE MobileNumber IS NOT NULL;

CREATE INDEX IX_Login_User
ON dbo.Login(UserId);

CREATE INDEX IX_OTP_Login
ON dbo.OTP(LoginId);

CREATE INDEX IX_Tokens_Login
ON dbo.Tokens(LoginId);

CREATE INDEX IX_Logs_User
ON dbo.Logs(UserId);

CREATE INDEX IX_ExternalLogin_User
ON dbo.ExternalLogins(UserId);

CREATE UNIQUE INDEX UX_ExternalLogin
ON dbo.ExternalLogins(Provider, ProviderUserId);