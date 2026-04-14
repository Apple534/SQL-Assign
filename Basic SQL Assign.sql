-- Task 1 : 
CREATE TABLE shipping_mode_dimension (
    ship_mode varchar(40),
    vehicle_company varchar(45),
    toll_required INTEGER,
    PRIMARY KEY (ship_mode, vehicle_company)
);

INSERT INTO shipping_mode_dimension VALUES
('Delivery Truck','Ashok Leyland',1),
('Air Freight','Air India',0),
('Rail Cargo','Indian Railways',1),
('Delivery Truck','Tata Motors',1),
('Air Freight','SpiceJet Cargo',0),
('Rail Cargo','IRCTC Logistics',0);

select * from shipping_mode_dimension
;

                                                                                                    -- Task 2 

-- A :
     select * from shipping_mode_dimension
     where toll_required = 1

;
-- B :
select 

count(ship_mode) as count_of_records

from shipping_mode_dimension   ;

-- C :
select 

  ship_mode ,
  vehicle_company
  
  from shipping_mode_dimension
  where ship_mode = "Air Freight"
;

                                   -------------------------------------------------------         -- Task 3--                -----------------------------------------------------------

ALTER TABLE shipping_mode_dimension
ADD toll_amount INTEGER;

-- (b)
UPDATE shipping_mode_dimension
SET toll_amount = 200
WHERE toll_required = 1;



UPDATE shipping_mode_dimension
SET toll_amount = 0
WHERE toll_required = 0;



-- (c)
DELETE FROM shipping_mode_dimension
WHERE vehicle_company = 'Air India';





   