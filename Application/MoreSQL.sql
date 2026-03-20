SELECT *
FROM "User";

SELECT *
FROM address;

ALTER TABLE Booking ADD COLUMN Start_Date DATE;
ALTER TABLE Booking ADD COLUMN End_Date DATE;

UPDATE Booking SET Start_Date = Booking_Date, End_Date = Booking_Date WHERE Start_Date IS NULL OR End_Date IS NULL;