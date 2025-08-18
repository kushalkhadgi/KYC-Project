Create Database NewUserData;


Use NewUserData;


--Display all the Table in DB
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';



--Describe about UserDetails Table
EXEC sp_help UserDetails;




--Account Type Dropdown
CREATE TABLE [ddlAccountTypeTable] (
    [AccountName] VARCHAR(100)
);
INSERT INTO [ddlAccountTypeTable] ([AccountName]) VALUES
('Current Account'),
('Saving Account'),
('Fixed Deposit Account'),
('Demat Account'),
('Recurring Deposit Account'),
('NRI Account');
select * from ddlAccountTypeTable;

drop table [ddlAccountTypeTable];

--Gender Dropdown
CREATE TABLE [ddlGenderTable] (
    [GenderName] VARCHAR(50)
);
INSERT INTO [ddlGenderTable] ([GenderName]) VALUES
('Male'),
('Female'),
('LGBTQ'),
('Others');
select * from ddlGenderTable;


--Preffered Branch Table
CREATE TABLE [ddlPreferedBranchTable] (
    [BranchName] VARCHAR(50),
    [BranchCode] INT
);
INSERT INTO [ddlPreferedBranchTable] ([BranchName], [BranchCode]) VALUES
('State Bank of India - Connaught Place', 110001),
('HDFC Bank - Jayanagar', 560011),
('ICICI Bank - Sohna Road', 122018),
('Axis Bank - Brigade Road', 560025),
('Punjab National Bank - Connaught Place', 110001),
('Bank of Baroda - Bandra', 400051),
('Canara Bank - MG Road', 560001),
('Kotak Mahindra Bank - Nariman Point', 400021),
('Union Bank of India - Fort', 400001),
('Bank of India - Dadar', 400014),
('Indian Bank - Egmore', 600008),
('Central Bank of India - Andheri', 400053);
select * from ddlPreferedBranchTable;


--Occupation Type Table
CREATE TABLE [ddlOccupationTable] (
    [OccupationType] VARCHAR(50)
);
INSERT INTO [ddlOccupationTable] ([OccupationType]) VALUES
('Employed'),
('Self-Employed'),
('Student'),
('Unemployed'),
('Others');
select * from ddlOccupationTable;


--Religion Table
CREATE TABLE [ddlReligionTable] (
    [ReligionName] VARCHAR(50)
);
INSERT INTO [ddlReligionTable] ([ReligionName]) VALUES
('Hindu'),
('Muslim'),
('Christian'),
('Buddhism'),
('Jain'),
('Sikh'),
('Others');
select * from ddlReligionTable;


--Caste Table
CREATE TABLE [ddlCasteTable] (
    [CasteName] VARCHAR(100)
);
INSERT INTO [ddlCasteTable] ([CasteName]) VALUES
('General'),
('Scheduled Castes (SC)'),
('Scheduled Tribes (ST)'),
('Other Backward Classes (OBC)');
select * from ddlCasteTable;


--Annual Income Table
CREATE TABLE [ddlAnnualIncomeTable] (
    [IncomeRange] VARCHAR(200)
);
INSERT INTO [ddlAnnualIncomeTable] ([IncomeRange]) VALUES
('Below 1 Lakh'),
('1 Lakh - 5 Lakhs'),
('5 Lakh - 12 Lakhs'),
('Above 12 Lakhs');
select * from ddlAnnualIncomeTable;

--Income Source Table
CREATE TABLE [ddlSourceIncomeTable] (
    [SourceName] VARCHAR(50)
);
INSERT INTO [ddlSourceIncomeTable] ([SourceName]) VALUES
('Salary'),
('Business'),
('Investments'),
('Others');
select * from ddlSourceIncomeTable;


--Net Worth Table
CREATE TABLE [ddlNetWorthTable] (
    [WorthRange] VARCHAR(50)
);
INSERT INTO [ddlNetWorthTable] ([WorthRange]) VALUES
('Below 50 Lakhs'),
('50 Lakhs - 1 Crore'),
('1 Crore - 3 Crore'),
('3 Crore - 5 Crore'),
('Above 5 Crore');
select * from ddlNetWorthTable;


--Country of Birth Table
CREATE TABLE [ddlCOBTable] (
    [CountryName] VARCHAR(50)
);
INSERT INTO [ddlCOBTable] ([CountryName]) VALUES
('United States'),
('India'),
('United Kingdom'),
('Canada'),
('Australia'),
('Germany'),
('France'),
('Japan'),
('China'),
('Brazil'),
('Others');
select * from ddlCOBTable;


--Marriage Status Table
CREATE TABLE [ddlMaritalStatusTable] (
    [MaritalStatus] VARCHAR(50)
);
INSERT INTO [ddlMaritalStatusTable] ([MaritalStatus]) VALUES
('Single'),
('Married'),
('Divorced'),
('Widowed');
select * from ddlMaritalStatusTable;


--Nominee Relation Table
CREATE TABLE [ddlNomineeRelationTable] (
    [NomineeRelation] VARCHAR(50)
);
INSERT INTO [ddlNomineeRelationTable] ([NomineeRelation]) VALUES
('Father'),
('Mother'),
('Spouse'),
('Sibling'),
('Children');
select * from ddlNomineeRelationTable;


--Address Proof Table
CREATE TABLE [ddlAddressProofTable] (
    [AddressProofDocument] VARCHAR(50)
);
INSERT INTO [ddlAddressProofTable] ([AddressProofDocument]) VALUES
('Passport'),
('Driving License'),
('Voter ID'),
('Utility Bill');
select * from ddlAddressProofTable;


--Country Dropdown Table
CREATE TABLE [ddlCountryTable] (
    [CountryID] INT PRIMARY KEY IDENTITY(1,1),
    [CountryName] NVARCHAR(100) NOT NULL
);
INSERT INTO [ddlCountryTable] ([CountryName]) VALUES
('United States'),
('Canada'),
('United Kingdom'),
('Germany'),
('France'),
('Japan'),
('China'),
('India'),
('Brazil'),
('Australia');


--State Dropdown Table
CREATE TABLE [ddlStateTable] (
    [StateID] INT PRIMARY KEY IDENTITY(1,1),
    [StateName] NVARCHAR(100) NOT NULL,
	[CountryID] INT NOT NULL,
    FOREIGN KEY (CountryID) REFERENCES [ddlCountryTable](CountryID)
);
/*United States*/
INSERT INTO [ddlStateTable] ([StateName], [CountryID]) VALUES
('New York', 1),
('Florida', 1),
('Illinois', 1),
('Pennsylvania', 1),
('California', 1),
('Texas', 1);
/*Canada*/
INSERT INTO [ddlStateTable] ([StateName], [CountryID]) VALUES
('Ontario', 2),
('Quebec', 2),
('British Columbia', 2),
('Alberta', 2),
('Manitoba', 2);
/*United Kingdom*/
INSERT INTO [ddlStateTable] ([StateName], [CountryID]) VALUES
('England', 3),
('Scotland', 3),
('Wales', 3);
/*Germany*/
INSERT INTO [ddlStateTable] ([StateName], [CountryID]) VALUES
('Bavaria', 4),
('North Rhine-Westphalia', 4),
('Baden-Wurttemberg', 4),
('Saxony', 4),
('Hesse', 4);
/*France*/
INSERT INTO [ddlStateTable] ([StateName], [CountryID]) VALUES
('Ile-de-France', 5),
('Auvergne-Rhône-Alpes', 5),
('Nouvelle-Aquitaine', 5),
('Occitanie', 5),
('Hauts-de-France', 5);
/*Japan*/
INSERT INTO [ddlStateTable] ([StateName], [CountryID]) VALUES
('Tokyo', 6),
('Kanagawa', 6),
('Osaka', 6),
('Aichi', 6),
('Hokkaido', 6);
/*China*/
INSERT INTO [ddlStateTable] ([StateName], [CountryID]) VALUES
('Beijing', 7),
('Guangdong', 7),
('Shandong', 7),
('Jiangsu', 7),
('Zhejiang', 7);
/*India*/
INSERT INTO [ddlStateTable] ([StateName], [CountryID]) VALUES
('Maharashtra', 8),
('Tamil Nadu', 8),
('Karnataka', 8),
('Uttar Pradesh', 8),
('West Bengal', 8);
/*Brazil*/
INSERT INTO [ddlStateTable] ([StateName], [CountryID]) VALUES
('Sao Paulo', 9),
('Rio de Janeiro', 9),
('Minas Gerais', 9),
('Bahia', 9),
('Parana', 9);
/*Australia*/
INSERT INTO [ddlStateTable] ([StateName], [CountryID]) VALUES
('New South Wales', 10),
('Victoria', 10),
('Queensland', 10),
('Western Australia', 10),
('South Australia', 10);


--District Dropdown Table
CREATE TABLE [ddlDistrictTable] (
    [DistrictID] INT PRIMARY KEY IDENTITY(1,1),
    [DistrictName] NVARCHAR(100) NOT NULL,
    [StateID] INT NOT NULL,
    FOREIGN KEY (StateID) REFERENCES [ddlStateTable](StateID)
);

/*United States - New York*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('New York County', 1),
('Kings County', 1),
('Queens County', 1),
('Suffolk County', 1),
('Nassau County', 1);
/*United States - Florida*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Miami-Dade County',2),
('Broward County',2),
('Palm Beach County',2),
('Hillsborough County',2),
('Orange County',2);
/*United States - Illinois*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Cook County',3),
('DuPage County',3),
('Lake County',3),
('Will County',3),
('Kane County',3);
/*United States - Florida*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Miami-Dade County',4),
('Broward County',4),
('Palm Beach County',4),
('Hillsborough County',4),
('Orange County',4);
/*United States - California*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Los Angeles County', 5),
('San Diego County', 5),
('Orange County', 5),
('Riverside County', 5),
('Santa Clara County', 5);
/*United States - Texas*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Harris County', 6),
('Dallas County', 6),
('Tarrant County', 6),
('Bexar County', 6),
('Travis County', 6);

/*Canada - Ontario*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Toronto', 7),
('Ottawa', 7),
('Peel Region', 7),
('York Region', 7),
('Halton Region', 7);
/*Canada - Quebec*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Montreal', 8),
('Quebec City', 8),
('Laval', 8),
('Gatineau', 8),
('Longueuil', 8);
/*Canada - British Columbia*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Vancouver', 9),
('Surrey', 9),
('Burnaby', 9),
('Victoria', 9),
('Kelowna', 9);
/*Canada - Alberta*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Calgary', 10),
('Edmonton', 10),
('Red Deer', 10),
('Lethbridge', 10),
('Grande Prairie', 10);
/*Canada - Manitoba*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Winnipeg', 11),
('Brandon', 11),
('Steinbach', 11),
('Portage la Prairie', 11),
('Thompson',11);

/*United Kingdom - England*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Greater London', 12),
('Greater Manchester', 12),
('West Midlands', 12),
('West Yorkshire', 12),
('Merseyside', 12);
/*United Kingdom - Scotland*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Glasgow City', 13),
('Edinburgh', 13),
('Aberdeenshire', 13),
('Fife', 13),
('Highland', 13);
/*United Kingdom - Wales*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Cardiff', 14),
('Swansea', 14),
('Rhondda Cynon Taf', 14),
('Carmarthenshire', 14),
('Newport', 14);

/*Germany - Bavaria*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Munich', 15),
('Nuremberg', 15),
('Augsburg', 15),
('Regensburg', 15),
('Wurzburg', 15);
/*Germany - North Rhine-Westphalia*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Cologne', 16),
('Dusseldorf', 16),
('Dortmund', 16),
('Essen', 16),
('Duisburg', 16);
/*Germany - Baden-Wurttemberg*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Stuttgart', 17),
('Karlsruhe', 17),
('Mannheim', 17),
('Freiburg im Breisgau', 17),
('Heidelberg', 17);
/*Germany - Saxony*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Leipzig', 18),
('Dresden', 18),
('Chemnitz', 18),
('Zwickau', 18),
('Plauen', 18);
/*Germany - Hesse*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Frankfurt am Main', 19),
('Wiesbaden', 19),
('Kassel', 19),
('Darmstadt', 19),
('Offenbach am Main', 19);

/*France - Ile-de-France*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Paris', 20),
('Seine-Saint-Denis', 20),
('Hauts-de-Seine', 20),
('Val-de-Marne', 20),
('Yvelines', 20);
/*France - Auvergne-Rhône-Alpes*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Lyon', 21),
('Saint-Étienne', 21),
('Grenoble', 21),
('Clermont-Ferrand', 21),
('Annecy', 21);
/*France - Nouvelle-Aquitaine*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Bordeaux', 22),
('Limoges', 22),
('Poitiers', 22),
('Pau', 22),
('La Rochelle', 22);
/*France - Occitanie*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Toulouse', 23),
('Montpellier', 23),
('Nîmes', 23),
('Perpignan', 23),
('Tarbes', 23);
/*France - Hauts-de-France*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Lille', 24),
('Amiens', 24),
('Roubaix', 24),
('Tourcoing', 24),
('Dunkerque', 24);

/*Japan - Tokyo*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Shinjuku', 25),
('Shibuya', 25),
('Minato', 25),
('Chiyoda', 25),
('Setagaya', 25);
/*Japan - Kanagawa*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Yokohama', 26),
('Kawasaki', 26),
('Sagamihara', 26),
('Fujisawa', 26),
('Odawara', 26);
/*Japan - Osaka*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Osaka', 27),
('Sakai', 27),
('Higashiōsaka', 27),
('Toyonaka', 27),
('Suita', 27);
/*Japan - Aichi*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Nagoya', 28),
('Toyota', 28),
('Okazaki', 28),
('Ichinomiya', 28),
('Toyohashi', 28);
/*Japan - Hokkaido*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Sapporo', 29),
('Asahikawa', 29),
('Hakodate', 29),
('Kushiro', 29),
('Tomakomai', 29);

/*China - Beijing*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Chaoyang', 30),
('Haidian', 30),
('Dongcheng', 30),
('Xicheng', 30),
('Fengtai', 30);
/*China - Guangdong*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Guangzhou', 31),
('Shenzhen', 31),
('Dongguan', 31),
('Foshan', 31),
('Zhongshan', 31);
/*China - Shandong*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Jinan', 32),
('Qingdao', 32),
('Yantai', 32),
('Weifang', 32),
('Zibo', 32);
/*China - Jiangsu*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Nanjing', 33),
('Suzhou', 33),
('Wuxi', 33),
('Changzhou', 33),
('Nantong', 33);
/*China - Zhejiang*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Hangzhou', 34),
('Ningbo', 34),
('Wenzhou', 34),
('Jiaxing', 34),
('Shaoxing', 34);

/*India - Maharashtra*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Mumbai', 35),
('Pune', 35),
('Nagpur', 35),
('Bhandara', 35),
('Chandrapur', 35),
('Nashik', 35);
/*India - Tamil Nadu*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Chennai', 36),
('Coimbatore', 36),
('Madurai', 36),
('Tiruchirappalli', 36),
('Salem', 36);
/*India - Karnataka*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Bengaluru Urban', 37),
('Mysuru', 37),
('Hubballi-Dharwad', 37),
('Belagavi', 37),
('Mangaluru', 37);
/*India - Uttar Pradesh*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Lucknow', 38),
('Kanpur Nagar', 38),
('Ghaziabad', 38),
('Agra', 38),
('Varanasi', 38);
/*India - West Bengal*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Kolkata', 39),
('North 24 Parganas', 39),
('South 24 Parganas', 39),
('Howrah', 39),
('Hooghly', 39);

/*Brazil - Sao Paulo*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Sao Paulo', 40),
('Guarulhos', 40),
('Campinas', 40),
('São Bernardo do Campo', 40),
('Santo Andre', 40);
/*Brazil - Rio de Janeiro*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Rio de Janeiro', 41),
('Sao Goncalo', 41),
('Duque de Caxias', 41),
('Nova Iguacu', 41),
('Niteroi', 41);
/*Brazil - Minas Gerais*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Belo Horizonte', 42),
('Uberlandia', 42),
('Contagem', 42),
('Juiz de Fora', 42),
('Betim', 42);
/*Brazil - Bahia*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Salvador', 43),
('Feira de Santana', 43),
('Vitoria da Conquista', 43),
('Camacari', 43),
('Itabuna', 43);
/*Brazil - Parana*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Curitiba', 44),
('Londrina', 44),
('Maringa', 44),
('Ponta Grossa', 44),
('Cascavel', 44);

/*Australia - New South Wales*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Sydney', 45),
('Newcastle', 45),
('Wollongong', 45),
('Central Coast', 45),
('Lake Macquarie', 45);
/*Australia - Victoria*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Melbourne', 46),
('Geelong', 46),
('Ballarat', 46),
('Bendigo', 46),
('Mildura', 46);
/*Australia - Queensland*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Brisbane', 47),
('Gold Coast', 47),
('Sunshine Coast', 47),
('Townsville', 47),
('Cairns', 47);
/*Australia - Western Australia*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Perth', 48),
('Mandurah', 48),
('Bunbury', 48),
('Geraldton', 48),
('Albany', 48);
/*Australia - South Australia*/
INSERT INTO [ddlDistrictTable] ([DistrictName], [StateID]) VALUES
('Adelaide', 49),
('Mount Gambier', 49),
('Whyalla', 49),
('Murray Bridge', 49),
('Port Augusta', 49);

select * from ddlCountryTable;
select * from ddlStateTable;
select * from ddlDistrictTable;

CREATE TABLE ddlApplicationStatusTable (
    StatusID INT PRIMARY KEY IDENTITY(1,1),
    StatusName VARCHAR(50) NOT NULL UNIQUE
);
INSERT INTO ddlApplicationStatusTable (StatusName) VALUES
('Approved'),
('Pending'),
('Rejected'); 
SELECT * FROM ddlApplicationStatusTable;

CREATE TABLE ddlClientTypeTable (
    ClientType VARCHAR(50) NOT NULL UNIQUE
);
INSERT INTO ddlClientTypeTable (ClientType) VALUES
('Individual'),
('Non Individual'); 
SELECT * FROM ddlClientTypeTable;

CREATE TABLE ddlExportRecordTable (
    ExportedRecordStatus VARCHAR(50),
);
INSERT INTO ddlExportRecordTable (ExportedRecordStatus) VALUES
('All'),
('Exported'),
('Non Exported');
SELECT * FROM ddlExportRecordTable;

CREATE TABLE ConstitutionTypes (
    ConstitutionID INT PRIMARY KEY IDENTITY,
    ConstitutionName VARCHAR(100)
);
INSERT INTO ConstitutionTypes (ConstitutionName) VALUES 
('Proprietorship'),
('Partnership'),
('Private Limited'),
('Public Limited'),
('OTHER');
Select * from ConstitutionTypes;

CREATE TABLE PEPCategories (
    PepID INT PRIMARY KEY IDENTITY,
    PepName VARCHAR(100)
);
INSERT INTO PEPCategories (PepName) VALUES 
('Government Official'),
('Politician'),
('Military Personnel');
select * from PEPCategories;

CREATE TABLE PEPRelatedCategories (
    PepRelatedID INT PRIMARY KEY IDENTITY,
    PepRelatedName VARCHAR(100)
);
INSERT INTO PEPRelatedCategories (PepRelatedName) VALUES 
('Family Member'),
('Close Associate'),
('Business Partner');
select * from PEPRelatedCategories;

CREATE TABLE RiskParameters (
    RiskID INT PRIMARY KEY IDENTITY,
    RiskName VARCHAR(100)
);
INSERT INTO RiskParameters (RiskName) VALUES 
('Low'),
('Medium'),
('High');
select * from RiskParameters;

CREATE TABLE AddressTypes (
    AddressTypeID INT PRIMARY KEY IDENTITY(1,1),
    AddressTypeName NVARCHAR(100) NOT NULL
);
INSERT INTO AddressTypes (AddressTypeName) VALUES
('Residential'),
('Business'),
('Registered Office'),
('Correspondence');
Select * from AddressTypes;

CREATE TABLE IdentityProofTable (
    DocumentID INT PRIMARY KEY IDENTITY(1,1),
    DocumentName NVARCHAR(255)
);
INSERT INTO IdentityProofTable (DocumentName)
VALUES 
('Resolution of the Board of Directors'),
('Authorised Signatory List with specimen signatures'),
('Certificate of Registration');
Select * from IdentityProofTable;



--User Uploaded Documents 
CREATE TABLE UserDocuments (
	[BankId] [int] NOT NULL,
	[CustomerId] [int] IDENTITY(1,1) PRIMARY KEY,
	[ClientType] [int] NOT NULL DEFAULT 0,
	[CustomerRefNumber] [varchar](20) NOT NULL,
	[Name] [varchar](256),
    [AadharNumber] [varchar](12) NULL,
    [CustomerPhoto] VARBINARY(MAX),
    [CustomerSignature] VARBINARY(MAX),
    [AadharCard] VARBINARY(MAX),
    [AddressProofDocument] VARBINARY(MAX),
    [AddressProofType] VARCHAR(255)
);
select * from UserDocuments;


SELECT * FROM UserDetails WHERE CustomerRefNumber = '16810476017514625066'


--Procedure for User Documents
CREATE PROCEDURE pr_a_UserDocumentsAddUpdate
    @BankId INT,
    @ClientType INT,
    @CustomerRefNumber VARCHAR(20),
    @Name VARCHAR(256) = NULL,
    @AadharNumber VARCHAR(12) = NULL,
    @CustomerPhoto VARBINARY(MAX) = NULL,
    @CustomerSignature VARBINARY(MAX) = NULL,
    @AadharCard VARBINARY(MAX) = NULL,
    @AddressProofDocument VARBINARY(MAX) = NULL,
    @AddressProofType VARCHAR(255) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO UserDocuments (
        BankId, ClientType, CustomerRefNumber, Name, AadharNumber,
        CustomerPhoto, CustomerSignature, AadharCard,
        AddressProofDocument,AddressProofType
    )
    VALUES (
        @BankId, @ClientType, @CustomerRefNumber, @Name, @AadharNumber,
        @CustomerPhoto, @CustomerSignature, @AadharCard,
        @AddressProofDocument, @AddressProofType
    );
END;

--Create UserDetail Table
CREATE TABLE [dbo].[UserDetails](
	[BankId] [int] NOT NULL,
	[CustomerId] [int] IDENTITY(1,1) PRIMARY KEY,
	[ClientType] [int] NOT NULL DEFAULT 0,
	[CustomerRefNumber] [varchar](20) NOT NULL,
	[AccountType] [varchar](50) NOT NULL,
	[PreferredBranch] [varchar](100) NOT NULL,
	[Name] [varchar](256) NOT NULL,
	[AadharNumber] [varchar](12) NULL,
	[PANNumber] [varchar](10) NULL,
	[PANHolderName] [varchar](100) NULL,
	[DrivingLicenceNumber] [varchar](20) NULL,
	[DrivingLicenceHolderName] [varchar](100) NULL,
	[MobileNo] [varchar](15) NULL,
	[EmailId] [varchar](256) NOT NULL,
	[DateOfBirth] [datetime] NULL,
	[Gender] [varchar](10) NULL,
	[MotherName] [varchar](256) NULL,
	[FatherName] [varchar](256) NULL,
	[MaritalStatus] [varchar](20) NULL,
	[SpouseName] [varchar](256) NULL,
	[PermanentCareof] [varchar](100) NULL,
	[PermanentLocation] [varchar](100) NULL,
	[PermanentStreet_house_Landmark] [varchar](100) NULL,
	[PermanentPostOffice] [varchar](100) NULL,
	[PermanentPinCode] [int] NULL,
	[PermanentCity] [varchar](100) NULL,
	[PermanentState] [varchar](100) NULL,
	[PermanentCountry] [varchar](100) NULL,
	[NonIndPerAddressType] [varchar](100) NULL,
	[NonIndPerAddress1] [varchar](256) NULL,
	[NonIndPerAddress2] [varchar](256) NULL,
	[NonIndPerPostOffice] [varchar](100) NULL,
	[NonIndPerPinCode] [int] NULL,
	[NonIndPerCity] [int] NULL,
	[NonIndPerState] [int] NULL,
	[NonIndPerCountry] [int] NULL,
	[NonIndComAddressType] [varchar](100) NULL,
	[NonIndComAddress1] [varchar](256) NULL,
	[NonIndComAddress2] [varchar](256) NULL,
	[NonIndComPostOffice] [varchar](100) NULL,
	[NonIndComPinCode] [int] NULL,
	[NonIndComCity] [int] NULL,
	[NonIndComState] [int] NULL,
	[NonIndComCountry] [int] NULL,
	[CommunicationCareof] [varchar](100) NULL,
	[CommunicationLocation] [varchar](100) NULL,
	[CommunicationStreet_house_Landmark] [varchar](100) NULL,
	[CommunicationPostOffice] [varchar](100) NULL,
	[CommunicationPinCode] [int] NULL,
	[CommunicationCity] [int] NULL,
	[CommunicationState] [int] NULL,
	[CommunicationCountry] [int] NULL,
	[Occupation] [varchar](100) NULL,
	[Religion] [varchar](100) NULL,
	[Caste] [varchar](50) NULL,
	[AnnualIncomeSlab] [varchar](100) NULL,
	[SourceOfIncome] [varchar](100) NULL,
	[NetWorthSlab] [varchar](100) NULL,
	[BirthCity] [varchar](100) NULL,
	[BirthCountry] [varchar](100) NULL,
	[IsNomineeRequired] [bit] NULL,
	[NomineeName] [varchar](256) NULL,
	[Relation] [varchar](100) NULL,
	[NomineeCareof] [varchar](100) NULL,
	[NomineeLocation] [varchar](100) NULL,
	[NomineeStreet_house_Landmark] [varchar](100) NULL,
	[NomineePostOffice] [varchar](100) NULL,
	[NomineePinCode] [int] NULL,
	[NomineeCity] [int] NULL,
	[NomineeState] [int] NULL,
	[NomineeCountry] [int] NULL,
	[isNomineeMinor] [bit] Default 0 ,
	[MinorDOB] [datetime] NULL,
	[GuardianName] [varchar](256) NULL,
	[GuardianRelation] [varchar](200) NULL,
	[NomineeNameOnPassBook] [char](1) NULL,
	[ChequeBookRequired] [BIT] NULL DEFAULT 0,
	[SMSBanking] [BIT] DEFAULT 0,
	[MobileBanking] [BIT] NULL DEFAULT 0,
	[ATMDebitCard] [BIT] NULL DEFAULT 0,
	[AddressProof] [varchar](50),
	[Nationality] [varchar](50) NULL,
	[OtherNationality] [varchar](50) NULL,
	[NSEListed] [varchar](10) NULL,
	[InCorporationDate] [datetime] NULL,
	[AuthorisedRegistrationNumber] [varchar](50) NULL,
	[ConstitutionType] [varchar](50) NULL,
	[OtherConstitutionType] [varchar](50) NULL,
	[FamilyOwnership] [BIT] DEFAULT 0,
	[EntityInvolved] [BIT] DEFAULT 0,
	[ForeignExchange] [BIT] DEFAULT 0,
	[MoneyLending] [BIT] DEFAULT 0,
	[PEPS] [varchar](100) NULL,
	[RelatedtoPEP] [varchar](50) NULL,
	[RiskParameter] [varchar](50) NULL,
	[Proprietor] [varchar](50) NULL,
	[ProprietorName] [varchar](256) NULL,
	[Form6061_PANNumber] [varchar](10) NULL,
	[Form6061_PANNumber_Text] [varchar](10) NULL,
	[TaxNumber] [varchar](50) NULL,
	[GSTNumber] [varchar](50) NULL,
	[TINIssueCountry] [varchar](100) NULL,
	[CountryofIncorporation] [varchar](100) NULL,
	[CountryofResidentasperTaxLaws] [varchar](100) NULL,
	[DateofBusinessCommencement] [datetime] NULL,
	[PlaceofIncorporation] [varchar](50) NULL,
	[AccountNumber] [varchar](20) NULL,
	[AccountOpeningDate] [datetime] NULL,
	[Status] [int] NULL DEFAULT 0,
	[StatusUpdationDate] [datetime] NULL,
	[StatusRemarks] [varchar](256) NULL,
	[CreatedBy] [int] NULL,
	[CreatedOn] [datetime] NULL,
	[LastModifiedBy] [int] NULL,
	[LastModifiedOn] [datetime] NULL,
	[IPAddress] [varchar](100) NULL,
	[isExported] [int] NULL DEFAULT 0);
select * from [UserDetails];


update UserDetails set isExported = 0 where isExported = 1;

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


CREATE TABLE DocumentDetails (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    TableID INT,              -- 1 = Identity Proof, 2 = Address Proof, 3 = Permanent Address Proof
    CheckboxID INT,           -- Row index (1, 2, 3, etc.)
    DocumentName NVARCHAR(255),
    DocRefNo NVARCHAR(100),
    IssuingAuthority NVARCHAR(100)
);
SELECT * FROM DocumentDetails;




select * from UserDocuments where CustomerRefNumber = '51752874159147317297';

select * from UserDetails where Status = 3;
