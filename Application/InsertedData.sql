INSERT INTO "User"(Email, Name) VALUES
('harry.kane@example.com', 'Harry Kane'),
('bukayo.saka@example.com', 'Bukayo Saka'),
('pep.guardiola@example.com', 'Pep Guardiola'), -- A
('jurgen.klopp@example.com', 'Jurgen Klopp'); -- A

INSERT INTO Agent(Email, Job_Title, Agency, Contact_Info) VALUES
('pep.guardiola@example.com', 'Senior Agent', 'Manchester Realty', '1234567890'),
('jurgen.klopp@example.com', 'Junior Agent', 'Liverpool Properties', '0987654321');

INSERT INTO Renter(Email, Budget, Preferred_Location, Move_in_Date) VALUES
('harry.kane@example.com', 3000.00, 'Brooklyn, NY', '2025-06-01'),
('bukayo.saka@example.com', 2500.00, 'Austin, TX', '2025-07-01');

INSERT INTO Address(Street, City, State, Zip, Email, Primary_Address) VALUES
('742 Evergreen Terrace', 'Springfield', 'IL', '62704', 'harry.kane@example.com', TRUE),
('123 Ocean Drive', 'Miami', 'FL', '33139', 'harry.kane@example.com', FALSE),
('456 Sunset Blvd', 'Los Angeles', 'CA', '90028', 'bukayo.saka@example.com', TRUE),
('99 High St', 'Boston', 'MA', '02110', 'pep.guardiola@example.com', TRUE),
('7 Hills Ave', 'Pittsburgh', 'PA', '15213', 'jurgen.klopp@example.com', TRUE);

INSERT INTO RewardProgram(Email, Points) VALUES
('harry.kane@example.com', 100),
('bukayo.saka@example.com', 0);

INSERT INTO CreditCard(Card_Number, CVV, Expiry_Date, Renter_Email, Billing_Address) VALUES
('4111111111111111', '123', '2026-01-01', 'harry.kane@example.com', 1),
('5555555555554444', '456', '2027-05-01', 'harry.kane@example.com', 2),
('4000123412341234', '789', '2026-09-01', 'bukayo.saka@example.com', 3);

INSERT INTO Neighborhood(Name, Crime_Rate, Nearby_Schools) VALUES
('Brooklyn', 30, 8),
('Austin Central', 20, 6),
('Downtown LA', 55, 4),
('South Beach', 40, 3);

INSERT INTO Property(Street, City, State, Zip, Price, Availability, Square_Footage, Description, Type, Agent_Email, Neighborhood)
VALUES
('11 Pitch Lane', 'Brooklyn', 'NY', '11201', 2800.00, TRUE, 1200, 'Beautiful family house with backyard.', 'House', 'pep.guardiola@example.com', 'Brooklyn'),
('88 Loft Rd', 'Austin', 'TX', '73301', 2400.00, TRUE, 850, 'Modern apartment downtown.', 'Apartment', 'jurgen.klopp@example.com', 'Austin Central'),
('1 Biz Park', 'Los Angeles', 'CA', '90001', 5000.00, TRUE, 5000, 'Perfect for startups.', 'Commercial Building', 'pep.guardiola@example.com', 'Downtown LA'),
('321 Beach Way', 'Miami', 'FL', '33139', 3500.00, TRUE, 1300, 'Beachside luxury vacation home.', 'Vacation Home', 'jurgen.klopp@example.com', 'South Beach'),
('77 Wide Plains', 'Austin', 'TX', '73301', 1500.00, TRUE, 0, 'Ideal for agricultural use.', 'Land', 'pep.guardiola@example.com', 'Austin Central');

INSERT INTO House(Property_ID, Number_of_rooms) VALUES
(1, 4);

INSERT INTO Apartment(Property_ID, Number_of_rooms, Building_Type) VALUES
(2, 2, 'High-rise');

INSERT INTO Commercial_Building(Property_ID, Building_Type) VALUES
(3, 'Office');

INSERT INTO Vacation_Home(Property_ID, Number_of_rooms) VALUES
(4, 3);

INSERT INTO Land(Property_ID, Purpose_of_land) VALUES
(5, 'Farming');

INSERT INTO Booking(Property_ID, Renter_Email, Booking_Date, Card_Number) VALUES
(1, 'harry.kane@example.com', '2025-04-10', '4111111111111111'), -- B1
(2, 'bukayo.saka@example.com', '2025-04-11', '4000123412341234'); -- B2
