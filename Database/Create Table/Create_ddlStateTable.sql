CREATE TABLE [ddlStateTable] (
    [StateID] INT PRIMARY KEY IDENTITY(1,1),
    [StateName] NVARCHAR(100) NOT NULL,
	[CountryID] INT NOT NULL,
    FOREIGN KEY (CountryID) REFERENCES [ddlCountryTable](CountryID)
);