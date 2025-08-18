Create DATABASE DynamicMenu;

use DynamicMenu;

CREATE TABLE Menu (
    ModuleId INT IDENTITY(1,1) PRIMARY KEY, -- Assuming ModuleId is an auto-incrementing primary key
	ModuleCode NVARCHAR(255),
    ModuleName NVARCHAR(255),
    IsActive BIT DEFAULT 1, -- Using BIT for boolean (0 or 1)
    CreatedBy NVARCHAR(255) DEFAULT NULL,
    CreatedOn DATETIME,
    LastModifiedBy INT DEFAULT NULL,
    LastModifiedOn DATETIME DEFAULT NULL,
);

-- Create Table for a_Menus
CREATE TABLE SubMenu (
    MenuId INT IDENTITY(1,1) PRIMARY KEY, -- Assuming MenuId is an auto-incrementing primary key
	ModuleId INT,
    MenuCaption NVARCHAR(255),
    Description NVARCHAR(255), -- Using NVARCHAR(MAX) for potentially longer descriptions
    ParentMenuId INT, -- Can be NULL for top-level menus, potentially a foreign key to MenuId
    NavigateURL NVARCHAR(255), -- Using NVARCHAR(MAX) for URLs
    IsActive BIT DEFAULT 1, -- Using BIT for boolean (0 or 1)
	SequenceNo INT DEFAULT NULL,
    CreatedBy INT DEFAULT NULL,
    CreatedOn DATETIME DEFAULT NULL,
    LastModifiedBy INT DEFAULT NULL,
    LastModifiedOn DATETIME DEFAULT NULL,
);


INSERT INTO Menu (ModuleCode, ModuleName, CreatedOn, LastModifiedBy, LastModifiedOn)
VALUES
('MMS', 'Mandate Management System', GETDATE(), NULL, NULL),
('YEA', 'Year End Activities', GETDATE(), NULL, NULL),
('M', 'Master', GETDATE(), NULL, NULL),
('U', 'Utilities', GETDATE(), NULL, NULL),
('NA', 'New Adaptions', GETDATE(), NULL, NULL);



select * from Menu;
select * from SubMenu;


INSERT INTO SubMenu (ModuleId, MenuCaption, Description, ParentMenuId, NavigateURL, SequenceNo, CreatedOn, LastModifiedBy, LastModifiedOn)
VALUES
-- ModuleId 1: MMS (Mandate Management System)
(1, 'Mandate Request', 'mandate request', NULL, '/mms/mandate-request', 1, GETDATE(), NULL, NULL),
(1, 'Create Input File', 'create input file', NULL, '/mms/create-input-file', 2, GETDATE(), NULL, NULL),
(1, 'Acknowledgement Files', 'acknowledgement file', NULL, '/mms/acknowledgement-files', 3, GETDATE(), NULL, NULL),
(1, 'Inward Files', 'inward files', NULL, '/mms/inward-files', 4, GETDATE(), NULL, NULL),
(1, 'MMS Reports', 'mms reports', NULL, '/mms/reports', 5, GETDATE(), NULL, NULL),
(1, 'ACH Sponser Bank Transactions', 'ach sponser bank transactions', NULL, '/mms/ach-sponser-bank-transactions', 6, GETDATE(), NULL, NULL),
(1, 'New Mandate Request', 'new mandate request', 1, '/mms/mandate-request/new', 1, GETDATE(), NULL, NULL),
(1, 'Mandate Amendment Request', 'mandate amendment request', 1, '/mms/mandate-request/amendment', 2, GETDATE(), NULL, NULL),
(1, 'Mandate Cancel Request', 'mandate cancel request', 1, '/mms/mandate-request/cancel', 3, GETDATE(), NULL, NULL),

-- ModuleId 2: YEA (Year End Activities)
(2, 'Balance Transfer', 'balance transfer', NULL, '/yea/balance-transfer', 1, GETDATE(), NULL, NULL),
(2, 'Centralize Profit and Loss Summation', 'centralize profit and loss summation', NULL, '/yea/centralize-pl-summation', 2, GETDATE(), NULL, NULL),
(2, 'Centralize Profit and Loss Summation Authorization', 'centralize profit and loss summation authorization', NULL, '/yea/centralize-pl-summation-auth', 3, GETDATE(), NULL, NULL),
(2, 'New Financial Year', 'new financial year', NULL, '/yea/new-financial-year', 4, GETDATE(), NULL, NULL),
(2, 'Year End', 'year end', NULL, '/yea/year-end', 5, GETDATE(), NULL, NULL),
(2, 'Profit and Loss Summation', 'profit and loss summation', NULL, '/yea/pl-summation', 6, GETDATE(), NULL, NULL),
(2, 'Passing Profit and Loss Summation', 'passing profit and loss summation', NULL, '/yea/passing-pl-summation', 7, GETDATE(), NULL, NULL),

-- ModuleId 3: M (Master)
(3, 'Loaker', 'locker', NULL, '/master/locker', 1, GETDATE(), NULL, NULL),
(3, 'Holding Amount', 'holding amount', NULL, '/master/holding-amount', 2, GETDATE(), NULL, NULL),
(3, 'NPA Classification', 'npa classification', NULL, '/master/npa-classification', 3, GETDATE(), NULL, NULL),
(3, 'Loaker Mode', 'locker mode', 17, '/master/locker/mode', 1, GETDATE(), NULL, NULL),
(3, 'Loaker Type', 'locker type', 17, '/master/locker/type', 2, GETDATE(), NULL, NULL),
(3, 'Loaker Master', 'locker master', 17, '/master/locker/master', 3, GETDATE(), NULL, NULL),
(3, 'Holding Amount Entry', 'holding amount entry', 18, '/master/holding-amount/entry', 1, GETDATE(), NULL, NULL),
(3, 'Holding Amount Authorization', 'holding amount authorization', 18, '/master/holding-amount/authorization', 2, GETDATE(), NULL, NULL),
(3, 'Holding Amount Release', 'holding amount release', 18, '/master/holding-amount/release', 3, GETDATE(), NULL, NULL),
(3, 'Holding Amount Release Authorization', 'holding amount release authorization', 18, '/master/holding-amount/release-auth', 4, GETDATE(), NULL, NULL),

-- ModuleId 4: U (Utilities)
(4, 'Update Daily Balancing', 'update daily balancing', NULL, '/utilities/update-daily-balancing', 1, GETDATE(), NULL, NULL),
(4, 'TTR Marking and Export', 'ttr marking and export', NULL, '/utilities/ttr-marking-export', 1, GETDATE(), NULL, NULL),
(4, 'Inter Branch Reconcilitation', 'inter branch reconcilitation', NULL, '/utilities/inter-branch-reconciliation', 2, GETDATE(), NULL, NULL),
(4, 'Device Master', 'device master', NULL, '/utilities/device-master', 3, GETDATE(), NULL, NULL),
(4, 'GST Data Export', 'gst data export', NULL, '/utilities/gst-data-export', 4, GETDATE(), NULL, NULL),
(4, 'Terrorist List Upload', 'terrorist list upload', NULL, '/utilities/terrorist-list-upload', 5, GETDATE(), NULL, NULL),
(4, 'Income GST Transaction', 'income gst transaction', NULL, '/utilities/income-gst-transaction', 6, GETDATE(), NULL, NULL),
(4, 'Income GST Transaction Pass', 'income gst transaction pass', NULL, '/utilities/income-gst-transaction-pass', 7, GETDATE(), NULL, NULL),
(4, 'Agent Device Configuration', 'agent device configuration', NULL, '/utilities/agent-device-configuration', 8, GETDATE(), NULL, NULL),
(4, 'Target Entry', 'target entry', NULL, '/utilities/target-entry', 9, GETDATE(), NULL, NULL),
(4, 'Black Listed Client Authorization', 'black listed client authorization', NULL, '/utilities/black-listed-client-auth', 10, GETDATE(), NULL, NULL),
(4, 'Black Listed Client', 'black listed client', NULL, '/utilities/black-listed-client', 11, GETDATE(), NULL, NULL),
(4, 'Demand Generation', 'demand generation', NULL, '/utilities/demand-generation', 12, GETDATE(), NULL, NULL),
(4, 'Share Ledger', 'share ledger', NULL, '/utilities/share-ledger', 13, GETDATE(), NULL, NULL),
(4, 'TDS Ledger View', 'tds ledger view', NULL, '/utilities/tds-ledger-view', 14, GETDATE(), NULL, NULL),
(4, 'SMS Registration', 'sms registration', NULL, '/utilities/sms-registration', 15, GETDATE(), NULL, NULL);



CREATE PROCEDURE p_InsertMenu
    @ModuleCode NVARCHAR(255),
    @ModuleName NVARCHAR(255)
AS
BEGIN
    INSERT INTO Menu (ModuleCode, ModuleName, IsActive, CreatedOn)
    VALUES (@ModuleCode, @ModuleName, 1, GETDATE());
END


CREATE PROCEDURE p_InsertSubMenu
    @ModuleId INT,
    @ParentMenuId INT = NULL,
    @MenuCaption NVARCHAR(255),
    @Description NVARCHAR(255),
    @NavigateURL NVARCHAR(500)
AS
BEGIN
    DECLARE @NextSequenceNo INT;
    
    -- Get the highest sequence number for the same ModuleId and ParentMenuId combination
    -- Handle both NULL and non-NULL ParentMenuId cases properly
    SELECT @NextSequenceNo = ISNULL(MAX(SequenceNo), 0) + 1
    FROM SubMenu 
    WHERE ModuleId = @ModuleId 
      AND (
          (@ParentMenuId IS NULL AND ParentMenuId IS NULL) OR 
          (@ParentMenuId IS NOT NULL AND ParentMenuId = @ParentMenuId)
      )
      AND IsActive = 1; -- Only consider active records for sequence calculation
    
    -- Insert the new record with the calculated sequence number
    INSERT INTO SubMenu (ModuleId, ParentMenuId, MenuCaption, NavigateURL, Description, SequenceNo, CreatedOn)
    VALUES (@ModuleId, @ParentMenuId, @MenuCaption, @NavigateURL, @Description, @NextSequenceNo, GETDATE());
    
    -- Return the inserted MenuId for reference
    SELECT SCOPE_IDENTITY() as NewMenuId, @NextSequenceNo as AssignedSequenceNo;
END


