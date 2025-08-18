CREATE TABLE [ddlDistrictTable] (
    [DistrictID] INT PRIMARY KEY IDENTITY(1,1),
    [DistrictName] NVARCHAR(100) NOT NULL,
    [StateID] INT NOT NULL,
    FOREIGN KEY (StateID) REFERENCES [ddlStateTable](StateID)
);