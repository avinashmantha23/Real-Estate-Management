UPDATE Neighborhood
SET crime_rate = 20, nearby_schools = 5
WHERE name = 'City Center';


SELECT *
FROM renter;

-- Add reward points column to Renter table
ALTER TABLE Renter ADD COLUMN Reward_Points DECIMAL(10,2) DEFAULT 0;

-- Update existing renters to have 0 reward points
UPDATE Renter SET Reward_Points = 0 WHERE Reward_Points IS NULL;