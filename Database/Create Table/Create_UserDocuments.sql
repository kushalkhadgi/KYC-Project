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