/*
--remove slash/* combos to remove multiline comments
--anything in square brackets must be changed by you
--these are modular; you may not need to use each section, they are isolated by multiline comments

--select database

USE [database name];
GO

--create table

--purpose: [purpose of the table]

CREATE TABLE [table name] (
    [table_pk] type, constraints
    [attribute] type, constraints
    [attribute] type, constraints
    [attribute] type, constraints
);
GO

*/
/*
--add, modify, remove columns as required

--add new col
ALTER TABLE [table name]
ADD [new attribute] type;

=-modify col
ALTER TABLE [table name]
ALTER COLUMN [attribute] type;

--modify col null/not null
ALTER TABLE [table name]
ALTER COLUMN [attribute] type null/not null;

--remove a col
ALTER TABLE [table]
*/

/*
--add foreign key to table

ALTER TABLE [table name]
ADD CONSTRAINT [fk_variable name_parent table name]
FOREIGN KEY ([variable name])
REFERENCES [parent table]([parent variable name])
ON UPDATE CASCADE
ON DELETE CASCADE;
GO

*/

/*
--add constraints

--add unique
ALTER TABLE [table name]
ADD CONSTRAINT [UQ_table name_attribute]
UNIQUE ([attribute]);

--composite unique
ALTER TABLE [table name]
ADD CONSTRAINT [UQ_table name_composite]
UNIQUE ([attribute 1], [attribute 2]);

--add default constraint (IE dates)
ALTER TABLE [table name]
ADD CONSTRAINT [DF_table name_date]
DEFAULT GETDATE() FOR [attribute];
*/

/*
--insert test data into table
--you want this to have as many attributes as variables in your table
INSERT INTO [table name] ([attribute], [attribute])
--ensure these match your datatypes
VALUES ('data','data');

*/
/*
--view table data

SELECT *
FROM [table name];
GO
*/