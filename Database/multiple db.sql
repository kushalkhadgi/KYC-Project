create database ClientBankDB;

USE ClientBankDB;

CREATE TABLE dbo.ClientBankDetails (
    ClientID INT IDENTITY(1,1) PRIMARY KEY,
    ClientName NVARCHAR(255) NOT NULL,
    ClientAddress NVARCHAR(255) NOT NULL,
    ValidFrom DATE NOT NULL,
    ValidTo DATE NOT NULL,
    DbUserID NVARCHAR(255) NOT NULL,
    DbPassword NVARCHAR(255) NOT NULL,
    DbSource NVARCHAR(255) NOT NULL,
    DbCatalog NVARCHAR(255) NOT NULL UNIQUE,
    ClientGUID UNIQUEIDENTIFIER DEFAULT NEWID(),
    BankLogo VARBINARY(MAX),
    AadharCard BIT DEFAULT 0,
    PANCard BIT DEFAULT 0,
    DrivingLicense BIT DEFAULT 0,
    VoterCard BIT DEFAULT 0,
    Passport BIT DEFAULT 0
);

CREATE PROCEDURE dbo.ManageClientBankDetails
    @Action VARCHAR(10), -- 'INSERT', 'UPDATE', 'DELETE'
    @ClientGUID UNIQUEIDENTIFIER = NULL, -- Required for UPDATE and DELETE
    @ClientName NVARCHAR(255) = NULL,
    @ClientAddress NVARCHAR(255) = NULL,
    @ValidFrom DATE = NULL,
    @ValidTo DATE = NULL,
    @DbUserID NVARCHAR(255) = NULL,
    @DbPassword NVARCHAR(255) = NULL,
    @DbSource NVARCHAR(255) = NULL,
    @DbCatalog NVARCHAR(255) = NULL, -- Only used for INSERT
    @BankLogo VARBINARY(MAX) = NULL,
    @AadharCard BIT = 0,
    @PANCard BIT = 0,
    @DrivingLicense BIT = 0,
    @VoterCard BIT = 0,
    @Passport BIT = 0
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        IF @Action = 'INSERT'
        BEGIN
            IF @ClientGUID IS NULL
            BEGIN
                SET @ClientGUID = NEWID();
            END;

            INSERT INTO dbo.ClientBankDetails (
                ClientName,
                ClientAddress,
                ValidFrom,
                ValidTo,
                DbUserID,
                DbPassword,
                DbSource,
                DbCatalog, -- DbCatalog is only set during INSERT
                ClientGUID,
                BankLogo,
                AadharCard,
                PANCard,
                DrivingLicense,
                VoterCard,
                Passport
            )
            VALUES (
                @ClientName,
                @ClientAddress,
                @ValidFrom,
                @ValidTo,
                @DbUserID,
                @DbPassword,
                @DbSource,
                @DbCatalog, -- DbCatalog is inserted only once
                @ClientGUID,
                @BankLogo,
                @AadharCard,
                @PANCard,
                @DrivingLicense,
                @VoterCard,
                @Passport
            );

            SELECT @ClientGUID AS ClientGUID; -- Return the newly inserted ClientGUID.
        END
        ELSE IF @Action = 'UPDATE'
        BEGIN
            IF @ClientGUID IS NULL
            BEGIN
                THROW 50001, 'ClientGUID is required for UPDATE', 1;
            END;

            UPDATE dbo.ClientBankDetails
            SET
                ClientName = @ClientName,
                ClientAddress = @ClientAddress,
                ValidFrom = @ValidFrom,
                ValidTo = @ValidTo,
                DbUserID = @DbUserID,
                DbPassword = @DbPassword,
                DbSource = @DbSource,
                BankLogo = ISNULL(@BankLogo, BankLogo),
                AadharCard = @AadharCard,
                PANCard = @PANCard,
                DrivingLicense = @DrivingLicense,
                VoterCard = @VoterCard,
                Passport = @Passport
            WHERE
                ClientGUID = @ClientGUID;

            SELECT @ClientGUID AS ClientGUID;
        END
        ELSE IF @Action = 'DELETE'
        BEGIN
            IF @ClientGUID IS NULL
            BEGIN
                THROW 50001, 'ClientGUID is required for DELETE', 1;
            END;

            DELETE FROM dbo.ClientBankDetails
            WHERE ClientGUID = @ClientGUID;

            SELECT @ClientGUID AS ClientGUID;
        END
        ELSE
        BEGIN
            THROW 50001, 'Invalid Action specified. Use INSERT, UPDATE, or DELETE.', 1;
        END;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH;
END;

select * from ClientBankDetails;
delete from ClientBankDetails where ClientID <> 52;



CREATE TABLE [Bank Admin Creation] (
    UserId INT PRIMARY KEY IDENTITY(1,1),
	ClientList VARCHAR(50) NOT NULL,
    UserName VARCHAR(255) NOT NULL,
    Password VARCHAR(255) NULL,
    EmailId VARCHAR(255) NOT NULL
);

CREATE PROCEDURE ManageBankAdmin
    @Action VARCHAR(20),     -- 'INSERT', 'UPDATE', 'UPDATE_PASSWORD'
    @UserId INT = NULL,      -- Used for UPDATE
    @ClientList VARCHAR(50) = NULL,
    @UserName VARCHAR(255) = NULL,
    @Password VARCHAR(255) = NULL,  
    @EmailId VARCHAR(255) = NULL,
    @Result INT OUTPUT       -- 1 = Success, 0 = Duplicate Username/Email, -1 = User Not Found
AS
BEGIN
    SET NOCOUNT ON;

    IF @Action = 'INSERT'
    BEGIN
        -- Check if Username or Email already exists
        IF EXISTS (SELECT 1 FROM [Bank Admin Creation] WHERE UserName = @UserName OR EmailId = @EmailId)
        BEGIN
            SET @Result = 0; -- Duplicate Found
            RETURN;
        END

        -- Insert new record without password
        INSERT INTO [Bank Admin Creation] (ClientList, UserName, EmailId)
        VALUES (@ClientList, @UserName, @EmailId);

        SET @Result = 1; -- Insert Success
        RETURN;
    END

    IF @Action = 'UPDATE'
    BEGIN
        -- Ensure user exists
        IF NOT EXISTS (SELECT 1 FROM [Bank Admin Creation] WHERE UserId = @UserId)
        BEGIN
            SET @Result = -1; -- User Not Found
            RETURN;
        END

        -- Update user details (excluding password)
        UPDATE [Bank Admin Creation]
        SET 
            ClientList = @ClientList,
            UserName = @UserName,
            EmailId = @EmailId
        WHERE UserId = @UserId;

        SET @Result = 1; -- Update Success
        RETURN;
    END

    IF @Action = 'UPDATE_PASSWORD'
    BEGIN
        -- Ensure user exists
        IF NOT EXISTS (SELECT 1 FROM [Bank Admin Creation] WHERE UserName = @UserName)
        BEGIN
            SET @Result = -1; -- User Not Found
            RETURN;
        END

        -- Update password
        UPDATE [Bank Admin Creation]
        SET Password = @Password
        WHERE UserName = @UserName;

        SET @Result = 1; -- Password Update Success
        RETURN;
    END
END;
GO



select * from [Bank Admin Creation];
delete from [Bank Admin Creation] where UserId = 7;


CREATE TABLE [Branch Creation] (
    BranchID INT IDENTITY(1,1) PRIMARY KEY,
    BranchName VARCHAR(255) NOT NULL,
    Address1 VARCHAR(255) NOT NULL,
    Address2 VARCHAR(255) NOT NULL,
    Address3 VARCHAR(255) NULL DEFAULT (''),
    Country VARCHAR(100) NOT NULL,
    State VARCHAR(100) NOT NULL,
    District VARCHAR(100) NOT NULL,
    Pincode VARCHAR(10) NOT NULL,
    CreationTimestamp DATETIME DEFAULT GETDATE()
);

select * from [Branch Creation];


SELECT
    bc.BranchID,
    bc.BranchName,
    bc.Address1,
    bc.Address2,
    bc.Address3,
    ct.CountryName,
    st.StateName,
    dt.DistrictName,
    bc.Pincode
FROM
    [ClientBankDB].[dbo].[Branch Creation] bc
INNER JOIN
    [NewUserData].[dbo].[ddlCountryTable] ct ON bc.Country = ct.CountryID
INNER JOIN
    [NewUserData].[dbo].[ddlStateTable] st ON bc.State = st.StateID
INNER JOIN
    [NewUserData].[dbo].[ddlDistrictTable] dt ON bc.District = dt.DistrictID;



CREATE TABLE [BankLogos] (
    BankLogoID INT IDENTITY(1,1) PRIMARY KEY,
    BankName NVARCHAR(255) NOT NULL,
    OriginalName NVARCHAR(255) NOT NULL,
    BankLogo VARBINARY(MAX) NOT NULL,
	isActive BIT DEFAULT 0
);

select * from BankLogos;

