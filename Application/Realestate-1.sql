
CREATE TABLE "User"(
	Email VARCHAR(255) PRIMARY KEY,
	Name VARCHAR(255) NOT NULL
);

CREATE TABLE Agent(
	Email VARCHAR(255) PRIMARY KEY,
	Job_Title VARCHAR(255) NOT NULL,
	Agency VARCHAR(255) NOT NULL,
	Contact_Info VARCHAR(15) NOT NULL,
	FOREIGN KEY (Email) REFERENCES "User"(Email)
);

CREATE TABLE Renter(
	Email VARCHAR(255) PRIMARY KEY,
	Budget DECIMAL(10, 2) NOT NULL,
	Preferred_Location TEXT NOT NULL,
	Move_in_Date DATE NOT NULL,
	FOREIGN KEY (Email) REFERENCES "User"(Email)
);

CREATE TABLE Address(
	AddressID SERIAL,
	Street VARCHAR(255) NOT NULL,
	City VARCHAR(255) NOT NULL,
	State VARCHAR(255) NOT NULL,
	Zip VARCHAR(255) NOT NULL,
    Email VARCHAR(255) NOT NULL,
	Primary_Address BOOLEAN DEFAULT FALSE,
	PRIMARY KEY (Email, AddressID),
    FOREIGN KEY (Email) REFERENCES "User"(Email) ON DELETE CASCADE
);

CREATE TABLE RewardProgram(
    Email VARCHAR(255) PRIMARY KEY,
    Points INTEGER NOT NULL,
    FOREIGN KEY (Email) REFERENCES Renter(Email)
);

CREATE TABLE CreditCard(
    Card_Number VARCHAR(16),
    CVV CHAR(3) NOT NULL,
    Expiry_Date DATE NOT NULL,
    Renter_Email VARCHAR(255) NOT NULL,
    Billing_Address INTEGER NOT NULL,
    PRIMARY KEY (Renter_Email, Card_Number),
	FOREIGN KEY (Renter_Email, Billing_Address) REFERENCES Address(Email, AddressID),
	FOREIGN KEY (Renter_Email) REFERENCES Renter(Email)
);

CREATE TABLE Neighborhood(
	Name VARCHAR(255) PRIMARY KEY,
	Crime_Rate INTEGER CHECK (Crime_Rate >= 0 AND Crime_Rate <= 100),
	Nearby_Schools INTEGER CHECK (Nearby_Schools >= 0)
);

CREATE TABLE Property(
	Property_ID SERIAL PRIMARY KEY,
	Street VARCHAR(255) NOT NULL,
	City VARCHAR(255) NOT NULL,
	State VARCHAR(255) NOT NULL,
	Zip VARCHAR(10) NOT NULL,
	Price DECIMAL(12, 2) NOT NULL,
    Availability BOOLEAN NOT NULL,
    Square_Footage DECIMAL(10, 2) NOT NULL,
	Description TEXT NOT NULL,
    Type VARCHAR(50) NOT NULL CHECK (Type IN ('House', 'Apartment', 'Commercial Building', 'Vacation Home', 'Land')),
    Agent_Email VARCHAR(255) NOT NULL,
    Neighborhood VARCHAR(255) NOT NULL,
    FOREIGN KEY (Agent_Email) REFERENCES Agent(Email),
	FOREIGN KEY (Neighborhood) REFERENCES Neighborhood(Name)
);

CREATE TABLE House(
	Property_ID INT PRIMARY KEY,
	Number_of_rooms INT NOT NULL,
    FOREIGN KEY (Property_ID) REFERENCES Property(Property_ID) ON DELETE CASCADE
);

CREATE TABLE Commercial_Building(
	Property_ID INTEGER PRIMARY KEY,
	Building_Type VARCHAR(255) NOT NULL,
    FOREIGN KEY (Property_ID) REFERENCES Property(Property_ID) ON DELETE CASCADE
);

CREATE TABLE Land(
	Property_ID INTEGER PRIMARY KEY,
	Purpose_of_land TEXT NOT NULL,
    FOREIGN KEY (Property_ID) REFERENCES Property(Property_ID) ON DELETE CASCADE
);

CREATE TABLE Vacation_Home(
	Property_ID INTEGER PRIMARY KEY,
	Number_of_rooms INTEGER NOT NULL,
    FOREIGN KEY (Property_ID) REFERENCES Property(Property_ID) ON DELETE CASCADE
);

CREATE TABLE Apartment(
	Property_ID INTEGER PRIMARY KEY,
	Number_of_rooms INTEGER NOT NULL,
	Building_Type VARCHAR(255) NOT NULL,
    FOREIGN KEY (Property_ID) REFERENCES Property(Property_ID) ON DELETE CASCADE
);

CREATE TABLE Booking(
    Booking_ID SERIAL PRIMARY KEY,
    Property_ID INTEGER NOT NULL,
    Renter_Email VARCHAR(255) NOT NULL,
    Booking_Date DATE NOT NULL,
	Card_Number VARCHAR(16) NOT NULL,
	FOREIGN KEY (Property_ID) REFERENCES Property(Property_ID),
    FOREIGN KEY (Renter_Email) REFERENCES Renter(Email),
	FOREIGN KEY (Renter_Email, Card_Number) REFERENCES CreditCard(Renter_Email, Card_Number)
);

-- 
CREATE INDEX Creditcard_index ON CreditCard(Renter_Email);
CREATE INDEX Property_index ON Booking(Property_ID);
CREATE INDEX Neighborhood_index ON Property(Neighborhood);
CREATE INDEX Agent_index ON Property(Agent_Email);

CREATE OR REPLACE FUNCTION update_reward_points()
RETURNS TRIGGER AS $$
DECLARE
    property_price DECIMAL;
BEGIN
    SELECT Price INTO property_price
    FROM Property
    WHERE Property_ID = NEW.Property_ID;

    UPDATE RewardProgram
    SET Points = Points + property_price
    WHERE Email = NEW.Renter_Email;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER reward_points_trigger
AFTER INSERT ON Booking
FOR EACH ROW
EXECUTE FUNCTION update_reward_points();

