CREATE DATABASE UserData
USE UserData

-- Stored Procedure to handle Insert, List, Update, and Delete operations for Personal Details
CREATE PROCEDURE pr_a_UserAddUpdate
    @p_tag NVARCHAR(1),           -- Tag to indicate action ("I" for Insert, "L" for List, "U" for Update, "D" for Delete)
    @UserID INT = NULL,           -- User ID for update or delete (used when required)
    @AccountType NVARCHAR(50) = NULL,
    @MobileNumber NVARCHAR(10) = NULL,
    @Email NVARCHAR(100) = NULL,
    @AadharNumber NVARCHAR(12) = NULL,
    @FullName NVARCHAR(100) = NULL,
    @Gender NVARCHAR(50) = NULL,
    @DOB DATE = NULL,
    @FatherName NVARCHAR(100) = NULL,
    @MotherName NVARCHAR(100) = NULL,
    @CO NVARCHAR(100) = NULL,
    @Street NVARCHAR(100) = NULL,
    @Location NVARCHAR(100) = NULL,
    @PO NVARCHAR(100) = NULL,
    @District NVARCHAR(50) = NULL,
    @State NVARCHAR(50) = NULL,
    @Country NVARCHAR(50) = NULL,
    @Pincode NVARCHAR(6) = NULL,
    @PreferredBranch NVARCHAR(100) = NULL,
    @PanNumber NVARCHAR(10) = NULL,
    @PanHolderName NVARCHAR(100) = NULL,
	@TrustedID NVARCHAR(11) = NULL
AS
BEGIN
    -- Check which operation to perform
    IF @p_tag = 'L'
    BEGIN
        -- List all user details if the @p_tag is 'L'
        SELECT UserID, AccountType, MobileNumber, Email, AadharNumber, FullName, Gender, DOB, FatherName, MotherName, CO, Street, Location, PO, District, State, Country, Pincode, PreferredBranch, PanNumber, PanHolderName, TrustedID
        FROM UserDetails
        ORDER BY FullName;
    END
    ELSE IF @p_tag = 'I'
    BEGIN
        -- Insert new user details if the @p_tag is 'I'
        INSERT INTO UserDetails (AccountType, MobileNumber, Email, AadharNumber, FullName, Gender, DOB, FatherName, MotherName, CO, Street, Location, PO, District, State, Country, Pincode, PreferredBranch, PanNumber, PanHolderName, TrustedID)
        VALUES (@AccountType, @MobileNumber, @Email, @AadharNumber, @FullName, @Gender, @DOB, @FatherName, @MotherName, @CO, @Street, @Location, @PO, @District, @State, @Country, @Pincode, @PreferredBranch, @PanNumber, @PanHolderName, @TrustedID);
    END
    ELSE IF @p_tag = 'U'
    BEGIN
        -- Update user details if the @p_tag is 'U' and @UserID is provided
        UPDATE UserDetails
        SET AccountType = @AccountType,
            MobileNumber = @MobileNumber,
            Email = @Email,
            AadharNumber = @AadharNumber,
            FullName = @FullName,
            Gender = @Gender,
            DOB = @DOB,
            FatherName = @FatherName,
            MotherName = @MotherName,
            CO = @CO,
            Street = @Street,
            Location = @Location,
            PO = @PO,
            District = @District,
            State = @State,
            Country = @Country,
            Pincode = @Pincode,
            PreferredBranch = @PreferredBranch,
            PanNumber = @PanNumber,
            PanHolderName = @PanHolderName,
			TrustedID = @TrustedID
        WHERE UserID = @UserID;
    END
    ELSE IF @p_tag = 'D'
    BEGIN
        -- Delete user if the @p_tag is 'D' and @UserID is provided
        DELETE FROM UserDetails
        WHERE UserID = @UserID;
    END
END;

-- Creating the UserDetails table to store personal details from the form
CREATE TABLE UserDetails
(
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    AccountType NVARCHAR(50),
    MobileNumber NVARCHAR(10),
    Email NVARCHAR(100),
    AadharNumber NVARCHAR(12),
    FullName NVARCHAR(100),
    Gender NVARCHAR(50),
    DOB DATE,
    FatherName NVARCHAR(100),
    MotherName NVARCHAR(100),
    CO NVARCHAR(100),
    Street NVARCHAR(100),
    Location NVARCHAR(100),
    PO NVARCHAR(100),
    District NVARCHAR(50),
    State NVARCHAR(50),
    Country NVARCHAR(50),
    Pincode NVARCHAR(6),
    PreferredBranch NVARCHAR(100),
    PanNumber NVARCHAR(10),
    PanHolderName NVARCHAR(100),
	TrustedID NVARCHAR(11)
);

-- Sample executions for testing the procedure

EXEC pr_a_UserAddUpdate @p_tag = 'L';
-- List user details

-- Insert new user details
EXEC pr_a_UserAddUpdate @p_tag = 'I', 
    @AccountType = 'Savings', 
    @MobileNumber = '9876543210', 
    @Email = 'test@example.com', 
    @AadharNumber = '123456789012', 
    @FullName = 'John Doe', 
    @Gender = 'Male', 
    @DOB = '1990-01-01', 
    @FatherName = 'Richard Doe', 
    @MotherName = 'Jane Doe', 
    @CO = 'Care of XYZ', 
    @Street = '456 Main St', 
    @Location = 'City Area', 
    @PO = '123 Post', 
    @District = 'Metro District', 
    @State = 'Example State', 
    @Country = 'Country Name', 
    @Pincode = '123456', 
    @PreferredBranch = 'State Bank of India - Connaught Place', 
    @PanNumber = 'ABCDE1234F', 
    @PanHolderName = 'John Doe';
	

-- Update user details (assuming UserID = 1)
EXEC pr_a_UserAddUpdate @p_tag = 'U', @UserID = 1, 
    @AccountType = 'Current', 
    @MobileNumber = '9876543211', 
    @Email = 'updated@example.com', 
    @AadharNumber = '123456789013', 
    @FullName = 'John Updated', 
    @Gender = 'Male', 
    @DOB = '1991-02-01', 
    @FatherName = 'Richard Updated', 
    @MotherName = 'Jane Updated', 
    @CO = 'Care of ABC', 
    @Street = '789 Updated St', 
    @Location = 'Updated Area', 
    @PO = '456 Updated Post', 
    @District = 'Updated District', 
    @State = 'Updated State', 
    @Country = 'Updated Country', 
    @Pincode = '654321', 
    @PreferredBranch = 'HDFC Bank - Jayanagar', 
    @PanNumber = 'ABCDE1234G', 
    @PanHolderName = 'John Updated';
	
-- Delete user details (assuming UserID = 1)
EXEC pr_a_UserAddUpdate @p_tag = 'D', @UserID = 1;

CREATE TABLE Country (
    CountryID INT PRIMARY KEY IDENTITY(1,1),
    CountryName VARCHAR(100) NOT NULL
);

CREATE TABLE State (
    StateID INT PRIMARY KEY IDENTITY(1,1),
    StateName VARCHAR(100) NOT NULL,
    CountryID INT FOREIGN KEY REFERENCES Country(CountryID)
);

CREATE TABLE District (
    DistrictID INT PRIMARY KEY IDENTITY(1,1),
    DistrictName VARCHAR(100) NOT NULL,
    StateID INT FOREIGN KEY REFERENCES State(StateID)
);

INSERT INTO Country (CountryName) VALUES 
('India'), 
('USA'), 
('Canada'), 
('Germany'), 
('Australia'), 
('Brazil'), 
('China'), 
('Russia'), 
('Japan'), 
('South Africa');

-- States for India
INSERT INTO State (StateName, CountryID) VALUES
('Maharashtra', 1), ('Karnataka', 1), ('Tamil Nadu', 1), 
('Gujarat', 1), ('Uttar Pradesh', 1), ('Rajasthan', 1), 
('West Bengal', 1), ('Punjab', 1), ('Kerala', 1), ('Odisha', 1);

-- Districts for India (StateID corresponds to the above states)
INSERT INTO District (DistrictName, StateID) VALUES
('Mumbai', 1), ('Pune', 1), ('Nagpur', 1), ('Nashik', 1), ('Solapur', 1), 
('Bangalore', 2), ('Mysore', 2), ('Mangalore', 2), ('Hubli', 2), ('Belgaum', 2), 
('Chennai', 3), ('Coimbatore', 3), ('Madurai', 3), ('Salem', 3), ('Erode', 3),
('Ahmedabad', 4), ('Surat', 4), ('Rajkot', 4), ('Vadodara', 4), ('Bhavnagar', 4),
('Lucknow', 5), ('Kanpur', 5), ('Varanasi', 5), ('Agra', 5), ('Meerut', 5);

-- States for USA
INSERT INTO State (StateName, CountryID) VALUES
('California', 2), ('Texas', 2), ('New York', 2), ('Florida', 2), 
('Illinois', 2), ('Pennsylvania', 2), ('Ohio', 2), ('Georgia', 2),
('North Carolina', 2), ('Michigan', 2);

-- Districts for USA
INSERT INTO District (DistrictName, StateID) VALUES
('Los Angeles', 11), ('San Francisco', 11), ('San Diego', 11), 
('Dallas', 12), ('Houston', 12), ('Austin', 12), 
('New York City', 13), ('Buffalo', 13), ('Rochester', 13), 
('Miami', 14), ('Orlando', 14), ('Tampa', 14);

-- States/Provinces for Canada
INSERT INTO State (StateName, CountryID) VALUES
('Ontario', 3), ('Quebec', 3), ('British Columbia', 3), 
('Alberta', 3), ('Manitoba', 3), ('Saskatchewan', 3), 
('Nova Scotia', 3), ('New Brunswick', 3), 
('Newfoundland and Labrador', 3), ('Prince Edward Island', 3);

-- Districts for Canada
INSERT INTO District (DistrictName, StateID) VALUES
('Toronto', 21), ('Ottawa', 21), ('Hamilton', 21),
('Montreal', 22), ('Quebec City', 22),
('Vancouver', 23), ('Victoria', 23), 
('Calgary', 24), ('Edmonton', 24), 
('Winnipeg', 25);

-- States for Germany
INSERT INTO State (StateName, CountryID) VALUES
('Bavaria', 4), ('Berlin', 4), ('Brandenburg', 4), 
('Hamburg', 4), ('Hesse', 4), ('Lower Saxony', 4), 
('North Rhine-Westphalia', 4), ('Rhineland-Palatinate', 4), 
('Saxony', 4), ('Thuringia', 4);

-- Districts for Germany
INSERT INTO District (DistrictName, StateID) VALUES
('Munich', 31), ('Nuremberg', 31),
('Berlin-Mitte', 32), 
('Hamburg-Mitte', 35), 
('Frankfurt', 36), ('Wiesbaden', 36), 
('Cologne', 38), ('Düsseldorf', 38),
('Leipzig', 39), 
('Erfurt', 40);

-- States for Australia
INSERT INTO State (StateName, CountryID) VALUES
('New South Wales', 5), ('Victoria', 5), ('Queensland', 5), 
('Western Australia', 5), ('South Australia', 5), ('Tasmania', 5), 
('Australian Capital Territory', 5), ('Northern Territory', 5), 
('Norfolk Island', 5), ('Jervis Bay Territory', 5);

-- Districts for Australia
INSERT INTO District (DistrictName, StateID) VALUES
('Sydney', 41), ('Newcastle', 41), ('Melbourne', 42), 
('Brisbane', 43), ('Perth', 44), ('Adelaide', 45), 
('Hobart', 46), ('Canberra', 47), ('Darwin', 48), ('Burnie', 49);

-- States for Brazil
INSERT INTO State (StateName, CountryID) VALUES
('São Paulo', 6), ('Rio de Janeiro', 6), ('Minas Gerais', 6), 
('Bahia', 6), ('Paraná', 6), ('Pernambuco', 6), 
('Rio Grande do Sul', 6), ('Ceará', 6), ('Amazonas', 6), 
('Pará', 6);

-- Districts for Brazil
INSERT INTO District (DistrictName, StateID) VALUES
('São Paulo City', 51), ('Campinas', 51), ('Rio City', 52), 
('Belo Horizonte', 53), ('Salvador', 54), 
('Curitiba', 55), ('Recife', 56), ('Porto Alegre', 57), 
('Fortaleza', 58), ('Manaus', 59);

-- Provinces for China
INSERT INTO State (StateName, CountryID) VALUES
('Beijing', 7), ('Shanghai', 7), ('Guangdong', 7), 
('Zhejiang', 7), ('Jiangsu', 7), ('Sichuan', 7), 
('Shandong', 7), ('Henan', 7), ('Hubei', 7), ('Hunan', 7);

-- Districts for China
INSERT INTO District (DistrictName, StateID) VALUES
('Dongcheng', 61), ('Xicheng', 61), ('Huangpu', 62), 
('Pudong', 62), ('Guangzhou', 63), ('Shenzhen', 63), 
('Hangzhou', 64), ('Nanjing', 65), ('Chengdu', 66), ('Qingdao', 67);


-- States for Russia
INSERT INTO State (StateName, CountryID) VALUES
('Moscow', 8), ('Saint Petersburg', 8), ('Novosibirsk', 8), 
('Yekaterinburg', 8), ('Kazan', 8), ('Nizhny Novgorod', 8), 
('Chelyabinsk', 8), ('Samara', 8), ('Omsk', 8), ('Rostov-on-Don', 8);

-- Districts for Russia
INSERT INTO District (DistrictName, StateID) VALUES
('Tverskoy', 71), ('Arbat', 71), ('Admiralteysky', 72), 
('Vasileostrovsky', 72), ('Leninsky', 73), 
('Central', 74), ('Sovetsky', 75), ('Kirovsky', 76), 
('Zheleznodorozhny', 77), ('Proletarsky', 78);

-- Prefectures for Japan
INSERT INTO State (StateName, CountryID) VALUES
('Tokyo', 9), ('Osaka', 9), ('Kyoto', 9), 
('Hokkaido', 9), ('Fukuoka', 9), ('Okinawa', 9), 
('Hiroshima', 9), ('Nagoya', 9), ('Saitama', 9), 
('Chiba', 9);

-- Districts for Japan
INSERT INTO District (DistrictName, StateID) VALUES
('Chiyoda', 81), ('Shinjuku', 81), ('Minato', 81), 
('Kita', 81), ('Osaka City', 82), 
('Kyoto City', 83), ('Sapporo', 84), ('Fukuoka City', 85), 
('Naha', 86), ('Nagoya City', 87);

-- Provinces for South Africa
INSERT INTO State (StateName, CountryID) VALUES
('Gauteng', 10), ('Western Cape', 10), ('KwaZulu-Natal', 10), 
('Eastern Cape', 10), ('Mpumalanga', 10), ('Free State', 10), 
('North West', 10), ('Limpopo', 10), ('Northern Cape', 10), 
('Western Cape', 10);

-- Districts for South Africa
INSERT INTO District (DistrictName, StateID) VALUES
('Johannesburg', 91), ('Pretoria', 91), ('Cape Town', 92), 
('Durban', 93), ('East London', 94), ('Bloemfontein', 96), 
('Polokwane', 98), ('Kimberley', 99), ('Pietermaritzburg', 93), 
('Nelspruit', 95);


SELECT CountryID, CountryName
FROM Country;

SELECT StateID, StateName
FROM State
WHERE CountryID = CountryID;  


SELECT DistrictID, DistrictName
FROM District
WHERE StateID = StateID;  

SELECT StateID, StateName
FROM State
WHERE CountryID = 1;

SELECT DistrictID, DistrictName
FROM District
WHERE StateID = 1;





EXEC sp_help UserDetails;

EXEC sp_helptext pr_a_UserAddUpdate;







EXEC pr_a_UserAddUpdate 
    @p_tag = 'I', 
    @AccountType = 'Savings', 
    @MobileNumber = '9876543210', 
    @Email = 'test@example.com', 
    @AadharNumber = '123456789012', 
    @FullName = 'John Doe', 
    @Gender = 'Male', 
    @DOB = '1990-01-01', 
    @FatherName = 'David Doe', 
    @MotherName = 'Sarah Doe', 
    @CO = 'C/O John Smith', 
    @Street = '123 Street', 
    @Location = 'City Center', 
    @PO = 'Post Office', 
    @District = 'Mumbai', 
    @State = 'Maharashtra', 
    @Country = 'India', 
    @Pincode = '400001', 
    @PreferredBranch = 'Main Branch', 
    @PanNumber = 'ABCDE1234F', 
    @PanHolderName = 'John Doe', 
    @TrustedID = 'TID12345678';




	CREATE TABLE UserDocuments (
	UploadDate DATETIME DEFAULT GETDATE(),
    AadharID INT PRIMARY KEY IDENTITY(1,1),
	CustomerPhoto VARBINARY(MAX) NULL,
    CustomerSignature VARBINARY(MAX) NULL,
    AadhaarCard VARBINARY(MAX) NULL,
    CommAddressProof VARBINARY(MAX) NULL,
);

exec sp_help UserDocuments;
