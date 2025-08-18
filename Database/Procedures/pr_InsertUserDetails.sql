CREATE PROCEDURE InsertUserDetails
    @BankId INT,
    @ClientType INT,
    @CustomerRefNumber VARCHAR(20),
    @AccountType VARCHAR(50),
    @PreferredBranch VARCHAR(100),
    @Name VARCHAR(256),
    @AadharNumber VARCHAR(12),
    @PANNumber VARCHAR(10),
    @PANHolderName VARCHAR(100),
    @MobileNo VARCHAR(15),
    @EmailId VARCHAR(256),
    @DateOfBirth DATE = NULL,                --DOB
    @Gender VARCHAR(10),
    @MotherName VARCHAR(256),
    @FatherName VARCHAR(256),
    @MaritalStatus VARCHAR(20),
    @SpouseName VARCHAR(256),
	@Nationality VARCHAR(50) NULL,
	@OtherNationality VARCHAR(50) NULL,
	@InCorporationDate DATE = NULL,                   --Incorporation Date
	@AuthorisedRegistrationNumber VARCHAR(50) NULL,
	@ConstitutionType VARCHAR(50) NULL,
	@OtherConstitutionType VARCHAR(50) NULL,
    @PermanentCareof VARCHAR(100),
    @PermanentLocation VARCHAR(100),
    @PermanentStreet_house_Landmark VARCHAR(100),
    @PermanentPostOffice VARCHAR(100),
    @PermanentPinCode INT,
    @PermanentCity VARCHAR(100),
    @PermanentState VARCHAR(100),
    @PermanentCountry VARCHAR(100),
    @CommunicationCareof VARCHAR(100),
    @CommunicationLocation VARCHAR(100),
    @CommunicationStreet_house_Landmark VARCHAR(100),
    @CommunicationPostOffice VARCHAR(100),
    @CommunicationPinCode INT,
    @CommunicationCity INT,
    @CommunicationState INT,
    @CommunicationCountry INT,
	@FamilyOwnership BIT = 0,
	@EntityInvolved BIT = 0,
	@ForeignExchange BIT = 0,
	@MoneyLending BIT = 0,
    @Occupation VARCHAR(100),
    @Religion VARCHAR(100),
    @Caste VARCHAR(50),
    @AnnualIncomeSlab VARCHAR(100),
    @SourceOfIncome VARCHAR(100),
    @NetWorthSlab VARCHAR(100),
    @BirthCity VARCHAR(100),
    @BirthCountry VARCHAR(100),
	@PEPS VARCHAR(100) NULL,
	@RelatedtoPEP VARCHAR(50) NULL,
	@RiskParameter VARCHAR(50) NULL,
	@Proprietor VARCHAR(50) NULL,
	@ProprietorName VARCHAR(256) NULL,
	@Form6061_PANNumber VARCHAR(10) NULL,
	@Form6061_PANNumber_Text VARCHAR(10) NULL,
	@TaxNumber VARCHAR(50) NULL,
	@GSTNumber VARCHAR(50) NULL,
	@TINIssueCountry VARCHAR(100) NULL,
	@CountryofIncorporation VARCHAR(100) NULL,
	@CountryofResidentasperTaxLaws VARCHAR(100) NULL,
	@DateofBusinessCommencement DATETIME = NULL,                 --Business Commencement Date
	@PlaceofIncorporation VARCHAR(50) NULL,
    @IsNomineeRequired BIT,
    @NomineeName VARCHAR(256),
    @Relation VARCHAR(100),
    @NomineeCareof VARCHAR(100),
    @NomineeLocation VARCHAR(100),
    @NomineeStreet_house_Landmark VARCHAR(100),
    @NomineePostOffice VARCHAR(100),
    @NomineePinCode INT,
    @NomineeCity INT,
    @NomineeState INT,
    @NomineeCountry INT,
    @isNomineeMinor BIT,
    @MinorDOB DATETIME = NULL,
    @GuardianName VARCHAR(256),
    @GuardianRelation VARCHAR(200),
    @NomineeNameOnPassBook CHAR(1),
    @ChequeBookRequired BIT = 0,
    @SMSBanking BIT = 0,
    @MobileBanking BIT = 0,
    @ATMDebitCard BIT = 0,
	@AddressProof VARCHAR(50) NULL,
	@NonIndComAddressType VARCHAR(100) NULL,
	@NonIndComAddress1 VARCHAR(256) NULL,
	@NonIndComAddress2 VARCHAR(256) NULL,
	@NonIndComCountry INT,
	@NonIndComState INT,
	@NonIndComCity INT,
	@NonIndComPinCode INT,
	@NonIndComPostOffice VARCHAR(100) NULL,
	@NonIndPerAddressType VARCHAR(100) NULL,
	@NonIndPerAddress1 VARCHAR(256) NULL,
	@NonIndPerAddress2 VARCHAR(256) NULL,
	@NonIndPerCountry INT,
	@NonIndPerState INT,
	@NonIndPerCity INT,
	@NonIndPerPinCode INT,
	@NonIndPerPostOffice VARCHAR(100) NULL,
	@CreatedOn Date = NULL,
    @CreatedBy INT,
    @IPAddress VARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    -- Allow only ClientType 1 and 2
    IF @ClientType NOT IN (1, 2)
    BEGIN
        RAISERROR('Only ClientType 1 and 2 are allowed.', 16, 1);
        RETURN;
    END

    IF @ClientType = 1
    BEGIN
        -- Insert for ClientType = 1 (Individual - Resident)
        INSERT INTO dbo.UserDetails (
            BankId, ClientType, CustomerRefNumber, AccountType, PreferredBranch, Name,
            AadharNumber, PANNumber, PANHolderName, MobileNo, EmailId, DateOfBirth, Gender,
            MotherName, FatherName, MaritalStatus, SpouseName,
            PermanentCareof, PermanentLocation, PermanentStreet_house_Landmark, PermanentPostOffice,
            PermanentPinCode, PermanentCity, PermanentState, PermanentCountry,
            CommunicationCareof, CommunicationLocation, CommunicationStreet_house_Landmark,
            CommunicationPostOffice, CommunicationPinCode, CommunicationCity, CommunicationState,
            CommunicationCountry, Occupation, Religion, Caste, AnnualIncomeSlab, SourceOfIncome,
            NetWorthSlab, BirthCity, BirthCountry, IsNomineeRequired, NomineeName, Relation,
            NomineeCareof, NomineeLocation, NomineeStreet_house_Landmark, NomineePostOffice,
            NomineePinCode, NomineeCity, NomineeState, NomineeCountry, isNomineeMinor, MinorDOB,
            GuardianName, GuardianRelation, NomineeNameOnPassBook,
            ChequeBookRequired, SMSBanking, MobileBanking, ATMDebitCard, AddressProof,
            CreatedOn, CreatedBy, IPAddress
        )
        VALUES (
            @BankId, @ClientType, @CustomerRefNumber, @AccountType, @PreferredBranch, @Name,
            @AadharNumber, @PANNumber, @PANHolderName, @MobileNo, @EmailId, @DateOfBirth, @Gender,
            @MotherName, @FatherName, @MaritalStatus, @SpouseName,
            @PermanentCareof, @PermanentLocation, @PermanentStreet_house_Landmark, @PermanentPostOffice,
            @PermanentPinCode, @PermanentCity, @PermanentState, @PermanentCountry,
            @CommunicationCareof, @CommunicationLocation, @CommunicationStreet_house_Landmark,
            @CommunicationPostOffice, @CommunicationPinCode, @CommunicationCity, @CommunicationState,
            @CommunicationCountry, @Occupation, @Religion, @Caste, @AnnualIncomeSlab, @SourceOfIncome,
            @NetWorthSlab, @BirthCity, @BirthCountry, @IsNomineeRequired, @NomineeName, @Relation,
            @NomineeCareof, @NomineeLocation, @NomineeStreet_house_Landmark, @NomineePostOffice,
            @NomineePinCode, @NomineeCity, @NomineeState, @NomineeCountry, @isNomineeMinor, @MinorDOB,
            @GuardianName, @GuardianRelation, @NomineeNameOnPassBook,
            @ChequeBookRequired, @SMSBanking, @MobileBanking, @ATMDebitCard, @AddressProof,
            GETDATE(), @CreatedBy, @IPAddress
        );
    END
    ELSE IF @ClientType = 2
    BEGIN
		INSERT INTO dbo.UserDetails (
			BankId, ClientType, CustomerRefNumber, AccountType, PreferredBranch, Name, Nationality, OtherNationality,
			IsNomineeRequired, InCorporationDate, AuthorisedRegistrationNumber, ConstitutionType, OtherConstitutionType,
			FamilyOwnership, EntityInvolved, ForeignExchange, MoneyLending, PEPS, RelatedtoPEP, RiskParameter,
			Proprietor, ProprietorName, Form6061_PANNumber, Form6061_PANNumber_Text,
			TaxNumber, GSTNumber, TINIssueCountry, CountryofIncorporation, CountryofResidentasperTaxLaws,
			DateofBusinessCommencement, PlaceofIncorporation,
			NonIndComAddressType, NonIndComAddress1, NonIndComAddress2, NonIndComCountry, NonIndComState,
			NonIndComCity, NonIndComPinCode, NonIndComPostOffice, MobileNo, EmailId,
			NonIndPerAddressType, NonIndPerAddress1, NonIndPerAddress2, NonIndPerCountry, NonIndPerState,
			NonIndPerCity, NonIndPerPinCode, NonIndPerPostOffice,
			CreatedOn, CreatedBy, IPAddress
		)
		VALUES (
			@BankId, @ClientType, @CustomerRefNumber, @AccountType, @PreferredBranch, @Name, @Nationality, @OtherNationality,
			@IsNomineeRequired, @InCorporationDate, @AuthorisedRegistrationNumber, @ConstitutionType, @OtherConstitutionType,
			@FamilyOwnership, @EntityInvolved, @ForeignExchange, @MoneyLending, @PEPS, @RelatedtoPEP, @RiskParameter,
			@Proprietor, @ProprietorName, @Form6061_PANNumber, @Form6061_PANNumber_Text,
			@TaxNumber, @GSTNumber, @TINIssueCountry, @CountryofIncorporation, @CountryofResidentasperTaxLaws,
			@DateofBusinessCommencement, @PlaceofIncorporation,
			@NonIndComAddressType, @NonIndComAddress1, @NonIndComAddress2, @NonIndComCountry, @NonIndComState,
			@NonIndComCity, @NonIndComPinCode, @NonIndComPostOffice, @MobileNo, @EmailId,
			@NonIndPerAddressType, @NonIndPerAddress1, @NonIndPerAddress2, @NonIndPerCountry, @NonIndPerState,
			@NonIndPerCity, @NonIndPerPinCode, @NonIndPerPostOffice,
			GETDATE(), @CreatedBy, @IPAddress
		);

    END
END
