USE master;
GO

CREATE DATABASE BankCardsProject;
GO

USE BankCardsProject;
GO

CREATE SCHEMA BRONZE;
GO




SELECT 
	SUM(CASE WHEN id IS NULL OR id = '' THEN 1 ELSE 0 END) as id,
	SUM(CASE WHEN current_age IS NULL OR current_age = '' THEN 1 ELSE 0 END) as current_age,	
	SUM(CASE WHEN [retirement_age] IS NULL OR [retirement_age] = '' THEN 1 ELSE 0 END) as [retirement_age],
	SUM(CASE WHEN [gender] IS NULL OR [gender] = '' THEN 1 ELSE 0 END) as [gender],
	SUM(CASE WHEN [per_capita_income] IS NULL OR [per_capita_income] = '' THEN 1 ELSE 0 END) as [per_capita_income]
FROM [BRONZE].[Users];



SELECT * FROM [BRONZE].[Users] 
WHERE 
TRY_CAST(current_age AS INT) IS NULL;



SELECT * FROM [BRONZE].[Users] 
WHERE 
TRY_CAST([credit_score] AS INT) IS NULL;


SELECT *
FROM [BRONZE].[Users] 
WHERE TRY_CAST(REPLACE([yearly_income], '$', '') AS INT) IS NULL;



SELECT *
FROM [BRONZE].[Users] 
WHERE 
TRY_CAST([current_age] AS INT) NOT BETWEEN 0 and 110;


SELECT *
FROM [BRONZE].[Users] 
WHERE 
TRY_CAST([credit_score] AS INT) NOT BETWEEN 300 and 850;


SELECT DISTINCT 
	gender,
	COUNT(*) AS cnt 
FROM [BRONZE].[Users]
GROUP BY gender;



SELECT 
	id,
	COUNT(*) AS cnt
FROM [BRONZE].[Users]
GROUP BY id
HAVING COUNT(*) > 1;
SELECT COUNT(*) AS total_rows FROM [BRONZE].[Users];


== Cards ==


SELECT 
	SUM(CASE WHEN id IS NULL OR id = '' THEN 1 ELSE 0 END) as id,
	SUM(CASE WHEN [client_id] IS NULL OR [client_id] = '' THEN 1 ELSE 0 END) as [client_id],	
	SUM(CASE WHEN [credit_limit] IS NULL OR [credit_limit] = '' THEN 1 ELSE 0 END) as [credit_limit],
	SUM(CASE WHEN [has_chip] IS NULL OR [has_chip] = '' THEN 1 ELSE 0 END) as [has_chip]
FROM [BRONZE].[Cards];



SELECT 
	c.*
FROM [BRONZE].[Cards] AS c
LEFT JOIN [BRONZE].[Users] AS u
	ON TRY_CAST(c.[client_id] AS INT) = TRY_CAST(u.id AS INT)
WHERE u.id IS NULL;



SELECT DISTINCT 
	[card_brand], 
	COUNT(*) AS cnt 
FROM [BRONZE].[Cards] 
GROUP BY [card_brand];




SELECT DISTINCT 
	[card_type], 
	COUNT(*) AS cnt 
FROM [BRONZE].[Cards] 
GROUP BY [card_type];



SELECT DISTINCT 
	[has_chip], 
	COUNT(*) AS cnt 
FROM [BRONZE].[Cards] 
GROUP BY [has_chip];


SELECT DISTINCT 
	[card_on_dark_web], 
	COUNT(*) AS cnt 
FROM [BRONZE].[Cards] 
GROUP BY [card_on_dark_web];



SELECT *
FROM [BRONZE].[Cards]
WHERE TRY_CAST(REPLACE([credit_limit], '$', '') AS INT) IS NULL;


SELECT 
	id,
	COUNT(*) AS cnt
FROM [BRONZE].[Cards]
GROUP BY id
HAVING COUNT(*) > 1;

SELECT COUNT(*) AS Total_Rows
FROM[BRONZE].[Cards]


==== Transactions ====



SELECT 
	SUM(CASE WHEN id IS NULL OR id = '' THEN 1 ELSE 0 END) as id,
	SUM(CASE WHEN [date] IS NULL OR [date] = '' THEN 1 ELSE 0 END) as [date],	
	SUM(CASE WHEN [merchant_city] IS NULL OR [merchant_city] = '' THEN 1 ELSE 0 END) as[merchant_city],
	SUM(CASE WHEN [merchant_state] IS NULL OR[merchant_state] = '' THEN 1 ELSE 0 END) as [merchant_state],
	SUM(CASE WHEN [zip] IS NULL OR [zip] = '' THEN 1 ELSE 0 END) as [zip],
	SUM(CASE WHEN [errors] IS NULL OR [errors] = '' THEN 1 ELSE 0 END) as [errors]
FROM [BRONZE].[Transactions];




SELECT * 
FROM [BRONZE].[Transactions]
WHERE
TRY_CAST([date] AS DATETIME) IS NULL;


SELECT *
FROM [BRONZE].[Transactions]
WHERE TRY_CAST(REPLACE([amount], '$', '') AS DECIMAL(12,2)) IS NULL;




SELECT COUNT(*) AS Orphan_cards
FROM [BRONZE].[Transactions] AS t
LEFT JOIN [BRONZE].[Cards] AS c
	ON TRY_CAST(t.[card_id] AS INT) = TRY_CAST(c.[id] AS INT)
WHERE c.id IS NULL;



SELECT COUNT(*) AS Orphan_users
FROM [BRONZE].[Transactions] AS t
LEFT JOIN [BRONZE].[Users] AS u
	ON TRY_CAST(t.[client_id] AS INT) = TRY_CAST(u.[id] AS INT)
WHERE u.[id] IS NULL;



SELECT DISTINCT	
	[errors],
	COUNT(*) AS cnt
FROM [BRONZE].[Transactions]
WHERE [errors] IS NOT NULL
GROUP BY [errors]
ORDER BY cnt DESC;


SELECT 
	id,
	COUNT(*) AS cnt
FROM [BRONZE].[Transactions]
GROUP BY id
HAVING COUNT(*) > 1;



SELECT COUNT(*) AS total_rows FROM [BRONZE].[Users] ;


===== Cards ======

SELECT 
	SUM(CASE WHEN id IS NULL OR id = '' THEN 1 ELSE 0 END) as id,
	SUM(CASE WHEN [client_id] IS NULL OR [client_id] = '' THEN 1 ELSE 0 END) as [client_id],	
	SUM(CASE WHEN [credit_limit] IS NULL OR [credit_limit] = '' THEN 1 ELSE 0 END) as [credit_limit],
	SUM(CASE WHEN [has_chip] IS NULL OR [has_chip] = '' THEN 1 ELSE 0 END) as [has_chip]
FROM [BRONZE].[Cards];



SELECT 
	c.*
FROM [BRONZE].[Cards] AS c
LEFT JOIN [BRONZE].[Users] AS u
	ON TRY_CAST(c.[client_id] AS INT) = TRY_CAST(u.id AS INT)
WHERE u.id IS NULL;


SELECT DISTINCT 
	[card_brand], 
	COUNT(*) AS cnt 
FROM [BRONZE].[Cards] 
GROUP BY [card_brand];

SELECT DISTINCT 
	[card_type], 
	COUNT(*) AS cnt 
FROM [BRONZE].[Cards] 
GROUP BY [card_type];


SELECT DISTINCT 
	[has_chip], 
	COUNT(*) AS cnt 
FROM [BRONZE].[Cards] 
GROUP BY [has_chip];


SELECT DISTINCT 
	[card_on_dark_web], 
	COUNT(*) AS cnt 
FROM [BRONZE].[Cards] 
GROUP BY [card_on_dark_web];


SELECT *
FROM [BRONZE].[Cards]
WHERE TRY_CAST(REPLACE([credit_limit], '$', '') AS INT) IS NULL;




SELECT 
	id,
	COUNT(*) AS cnt
FROM [BRONZE].[Cards]
GROUP BY id
HAVING COUNT(*) > 1;

SELECT COUNT(*) AS Total_Rows
FROM[BRONZE].[Cards]


===== Transactions ====



SELECT 
	SUM(CASE WHEN id IS NULL OR id = '' THEN 1 ELSE 0 END) as id,
	SUM(CASE WHEN [date] IS NULL OR [date] = '' THEN 1 ELSE 0 END) as [date],	
	SUM(CASE WHEN [merchant_city] IS NULL OR [merchant_city] = '' THEN 1 ELSE 0 END) as[merchant_city],
	SUM(CASE WHEN [merchant_state] IS NULL OR[merchant_state] = '' THEN 1 ELSE 0 END) as [merchant_state],
	SUM(CASE WHEN [zip] IS NULL OR [zip] = '' THEN 1 ELSE 0 END) as [zip],
	SUM(CASE WHEN [errors] IS NULL OR [errors] = '' THEN 1 ELSE 0 END) as [errors]
FROM [BRONZE].[Transactions];




SELECT * 
FROM [BRONZE].[Transactions]
WHERE
TRY_CAST([date] AS DATETIME) IS NULL;



SELECT *
FROM [BRONZE].[Transactions]
WHERE TRY_CAST(REPLACE([amount], '$', '') AS DECIMAL(12,2)) IS NULL;




SELECT COUNT(*) AS Orphan_cards
FROM [BRONZE].[Transactions] AS t
LEFT JOIN [BRONZE].[Cards] AS c
	ON TRY_CAST(t.[card_id] AS INT) = TRY_CAST(c.[id] AS INT)
WHERE c.id IS NULL;



SELECT COUNT(*) AS Orphan_users
FROM [BRONZE].[Transactions] AS t
LEFT JOIN [BRONZE].[Users] AS u
	ON TRY_CAST(t.[client_id] AS INT) = TRY_CAST(u.[id] AS INT)
WHERE u.[id] IS NULL;


SELECT DISTINCT	
	[errors],
	COUNT(*) AS cnt
FROM [BRONZE].[Transactions]
WHERE [errors] IS NOT NULL
GROUP BY [errors]
ORDER BY cnt DESC;


SELECT 
	id,
	COUNT(*) AS cnt
FROM [BRONZE].[Transactions]
GROUP BY id
HAVING COUNT(*) > 1;




CREATE SCHEMA SILVER;
GO

-- 1 SILVER.User

SELECT
	TRY_CAST(id AS INT)			AS user_id,
	TRY_CAST([current_age] AS INT)   AS current_age,
	TRY_CAST([retirement_age] AS INT)	AS retirement_age,
	TRY_CAST([birth_year] AS INT)	AS [birth_year], 
	TRY_CAST([birth_month] AS INT)	AS [birth_month],
	NULLIF( LTRIM(RTRIM([gender]))  ,'')	AS [gender],
	NULLIF( LTRIM(RTRIM([address]))  ,'')	AS [address],
	TRY_CAST([latitude] AS DECIMAL(9,4))	AS [latitude],
	TRY_CAST([longitude] AS DECIMAL(9,4))	AS [longitude],
	TRY_CAST(REPLACE([per_capita_income], '$', '')  AS DECIMAL(12,2)) AS [per_capita_income],
	TRY_CAST(REPLACE([yearly_income], '$', '')		AS DECIMAL(12,2)) AS [yearly_income],
	TRY_CAST(REPLACE([total_debt], '$', '')			AS DECIMAL(12,2)) AS [total_debt],
	TRY_CAST([credit_score] AS INT)		AS [credit_score],
	TRY_CAST([num_credit_cards] AS INT)		AS [num_credit_cards]
INTO SILVER.Users
FROM [BRONZE].[Users]

ALTER TABLE [SILVER].[Users] ALTER COLUMN user_id INT NOT NULL;

ALTER TABLE  [SILVER].[Users] ADD CONSTRAINT PK_SILVR_Users 
PRIMARY KEY(user_id);


-- 2 SILVER.CARDS
SELECT 
	TRY_CAST(id AS INT)    AS card_id,
	TRY_CAST([client_id] AS INT)  AS user_id,
	NULLIF( LTRIM(RTRIM([card_brand]))  ,'')   AS [card_brand],
	NULLIF( LTRIM(RTRIM([card_type]))  ,'')	   AS [card_type],
	[card_number]   AS card_number,
	[expires]	   AS [expires],
	TRY_CAST([cvv] AS INT)	     AS [cvv],
	CASE WHEN UPPER(LTRIM(RTRIM([has_chip]))) = 'YES' THEN 1 ELSE 0 END	AS [has_chip],
	TRY_CAST([num_cards_issued] AS INT)		   AS [num_cards_issued],
	TRY_CAST(REPLACE([credit_limit], '$', '')  AS DECIMAL(12,2)) AS [credit_limit],
	[acct_open_date]   AS [acct_open_date],
	TRY_CAST([year_pin_last_changed] AS INT)   AS [year_pin_last_changed],
	CASE WHEN UPPER(LTRIM(RTRIM(card_on_dark_web))) = 'YES' THEN 1 ELSE 0 END AS card_on_dark_web
INTO SILVER.Cards
FROM [BRONZE].[Cards]

ALTER TABLE  SILVER.Cards ALTER COLUMN card_id INT NOT NULL;

ALTER TABLE   SILVER.Cards ADD CONSTRAINT PK_SILVR_Cards
PRIMARY KEY(card_id);


-- 3 Silver Transactions

SELECT
	TRY_CAST(id AS INT)		   AS transaction_id,
	TRY_CAST([date] AS DATETIME)	   AS [date],
	TRY_CAST([client_id] AS INT)	   AS [client_id],
	TRY_CAST([card_id] AS INT)		   AS [card_id],
	TRY_CAST(REPLACE([amount], '$', '')        AS DECIMAL(12,2)) AS [amount],
	NULLIF( LTRIM(RTRIM([use_chip]))  ,'')     AS [use_chip],
	TRY_CAST([merchant_id] AS INT)	   AS [merchant_id],
	NULLIF( LTRIM(RTRIM([merchant_city])) ,'') AS [merchant_city],
	NULLIF( LTRIM(RTRIM([merchant_state])),'') AS [merchant_state],
	TRY_CAST([mcc] AS INT)	   AS [mcc],
	NULLIF( LTRIM(RTRIM([errors])),'')     AS [errors]
INTO SILVER.Transactions
FROM [BRONZE].[Transactions]


ALTER TABLE  SILVER.Transactions ALTER COLUMN transaction_id INT NOT NULL;

ALTER TABLE   SILVER.Transactions ADD CONSTRAINT PK_SILVER_Transactions
PRIMARY KEY(transaction_id);


CREATE SCHEMA GOLD;
GO

-- 1 GOLD.DimDate 
CREATE TABLE GOLD.DimDate (
	date_key INT NOT NULL PRIMARY KEY,
	full_date DATE NOT NULL,
	[year] INT,
	[quarter] INT,
	[month] INT,
	month_name VARCHAR(20),
	[day] INT,
	day_name VARCHAR(20),
	is_weekend BIT
)



DECLARE @start_date Date, @end_date DATE, @current_date Date;



SELECT
	@start_date = CAST(MIN([date]) AS DATE),
	@end_date   = CAST(MAX([date]) AS DATE)
FROM [SILVER].[Transactions];

SET @current_date = @start_date;


WHILE @current_date <= @end_date
BEGIN
	INSERT INTO GOLD.DimDate (
		date_key,
		full_date,
		[year],
		[quarter],
		[month],
		month_name,
		[day],
		day_name,
		is_weekend )

	VALUES(
		CAST(FORMAT(@current_date, 'yyyyMMdd') AS INT),
		@current_date,
		YEAR(@current_date),
		DATEPART(QUARTER, @current_date),
		MONTH(@current_date),
		DATENAME(MONTH, @current_date),
		DAY(@current_date),
		DATENAME(WEEKDAY, @current_date),
		CASE WHEN DATEPART(WEEKDAY, @current_date) IN (1,7) THEN 1 ELSE 0 END
	)	
	SET @current_date = DATEADD(DAY,1,@current_date);
END;



-- 2 DimUser

SELECT *
INTO GOLD.DimUser
FROM SILVER.Users;

ALTER TABLE GOLD.DimUser ALTER COLUMN user_id INT NOT NULL;
ALTER TABLE GOLD.DimUser ADD CONSTRAINT PK_GOLD_User PRIMARY KEY (user_id);


-- 3 DimCard

SELECT *
INTO GOLD.DimCard
FROM [SILVER].[Cards];

ALTER TABLE GOLD.DimCard ALTER COLUMN card_id INT NOT NULL;
ALTER TABLE GOLD.DimCard ADD CONSTRAINT PK_GOLD_Card PRIMARY KEY (card_id);


-- 4 DimMerchant

WITH MerchhantMCC AS (

	SELECT 
		[merchant_id],
		[mcc],
		COUNT(*) AS cnt,
		ROW_NUMBER() OVER (PARTITION BY  [merchant_id] ORDER BY COUNT(*) DESC) AS rn
	FROM [SILVER].[Transactions]
	WHERE [merchant_id] IS NOT NULL
	GROUP BY [merchant_id], [mcc])

SELECT 
	[merchant_id],
	[mcc]
INTO GOLD.DimMerchant
FROM MerchhantMCC
WHERE rn = 1;
	

ALTER TABLE GOLD.DimMerchant ALTER COLUMN [merchant_id] INT NOT NULL;
ALTER TABLE GOLD.DimMerchant ADD CONSTRAINT PK_GOLD_Merchant PRIMARY KEY ([merchant_id]);




-- 5 Fact_Transactions

SELECT
	[transaction_id],
	CAST(FORMAT([date], 'yyyyMMdd') AS INT) AS date_key,
	[client_id],
	[card_id],
	[amount],
	[use_chip],
	[merchant_id],
	[merchant_city],
	[merchant_state],
	[mcc],
	[errors]
INTO GOLD.FactTransactions
FROM [SILVER].[Transactions]



ALTER TABLE GOLD.FactTransactions ALTER COLUMN [transaction_id] INT NOT NULL;

ALTER TABLE GOLD.FactTransactions ADD CONSTRAINT PK_GOLD_Transactions  PRIMARY KEY ([transaction_id]);


ALTER TABLE GOLD.FactTransactions
	ADD CONSTRAINT FK_Fact_DimDate FOREIGN KEY (date_key) REFERENCES [GOLD].[DimDate](date_key);


ALTER TABLE GOLD.FactTransactions
ADD CONSTRAINT FK_Fact_DimUser FOREIGN KEY ([client_id]) REFERENCES [GOLD].[DimUser] (user_id);

ALTER TABLE GOLD.FactTransactions
	ADD CONSTRAINT FK_FACT_DimCard FOREIGN KEY ([card_id]) REFERENCES  [GOLD].[DimCard] ([card_id]);

ALTER TABLE GOLD.FactTransactions
	ADD CONSTRAINT FK_FACT_DimMercant FOREIGN KEY ([merchant_id]) REFERENCES  [GOLD].[DimMerchant] ([merchant_id]);


CREATE INDEX IX_FACT_DateKey ON  [GOLD].[FactTransactions](date_key);
CREATE INDEX IX_FACT_ClientId ON [GOLD].[FactTransactions]([client_id]);
CREATE INDEX IX_FACT_CardId ON [GOLD].[FactTransactions]([card_id]);
CREATE INDEX IX_FACT_MerchantId ON [GOLD].[FactTransactions]([merchant_id]);



