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