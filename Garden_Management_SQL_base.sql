-- DB Creation
drop schema if exists garden_management_system;
create schema garden_management_system;

use garden_management_system;

CREATE TABLE PLANT
(
  plant_ID INT,
  latin_name VARCHAR(100),
  colloquial_name VARCHAR(100),
  elevation INT,
  precipitation INT,
  sunlight VARCHAR(30),
  num_harvests INT,
  PRIMARY KEY (plant_ID)
);

CREATE TABLE HARVEST
(
	plant_product_id INT,
    plant_product_name VARCHAR(100),
    harvested_amount INT,
    PRIMARY KEY (plant_product_id)
);

ALTER TABLE PLANT ADD COLUMN product_id INT;
ALTER TABLE PLANT ADD FOREIGN KEY (product_id) REFERENCES HARVEST(plant_product_id);

CREATE TABLE MARKET_STALLS
(
  vendor_name VARCHAR(100),
  stall_number INT,
  street_num INT,
  street_name VARCHAR(100),
  city VARCHAR(100),
  state VARCHAR(50),
  country VARCHAR(50),
  zip VARCHAR(10),
  PRIMARY KEY (stall_number, street_num, street_name, city, state, country)
);

CREATE TABLE STALL_INVENTORY
(
	product_id INT,
    product_name VARCHAR(100),
    amount INT,
    stall_id VARCHAR(311),
    PRIMARY KEY (product_id),
    FOREIGN KEY STALL_INVENTORY(product_id) REFERENCES HARVEST(plant_product_id),
    FOREIGN KEY STALL_INVENTORY(stall_id) REFERENCES MARKET_STALLS(CONCAT(CAST(stall_number AS VARCHAR(3)), ' ', CAST(street_number AS VARCHAR(3)), ' ', street_name, ' ', city, ' ', state, ' ', country))
);

drop table STALL_INVENTORY;

CREATE TABLE WATER_ALLOTMENT
(
  watering_frequency INT,
  p_ID INT,
  PRIMARY KEY (watering_frequency),
  FOREIGN KEY (p_ID) REFERENCES PLANT(plant_ID)
);

CREATE TABLE GARDENER
(
  employee_id INT,
  first_name VARCHAR(50),
  middle_name VARCHAR(50),
  last_name VARCHAR(50),
  salary DECIMAL(10,2),
  house_number INT,
  street_name VARCHAR(100),
  appartment_num VARCHAR(10),
  city VARCHAR(100),
  state VARCHAR(100),
  country VARCHAR(50),
  zip_code VARCHAR(10),
  date_of_birth DATE,
  schedule VARCHAR(100),
  stall_number INT,
  watering_frequency INT,
  PRIMARY KEY (employee_id),
  FOREIGN KEY (stall_number) REFERENCES MARKET_STALLS(stall_number),
  FOREIGN KEY (watering_frequency) REFERENCES WATER_ALLOTMENT(watering_frequency)
);

CREATE TABLE HORTICULTURE_CLASS
(
  course_id INT,
  title VARCHAR(100),
  university VARCHAR(100),
  prerequisite_id INT,
  PRIMARY KEY (course_id),
  FOREIGN KEY (prerequisite_id) REFERENCES HORTICULTURE_CLASS(course_id) // warning: circular dependency detected
);

CREATE TABLE GARDEN_PLOT
(
  minimum_gardeners_needed INT,
  garden_plot_id INT,
  p_ID INT,
  PRIMARY KEY (garden_plot_id),
  FOREIGN KEY (p_ID) REFERENCES PLANT(plant_ID)
);

CREATE TABLE CARETAKER
(
  p_ID INT,
  employee_id INT,
  PRIMARY KEY (p_ID, employee_id),
  FOREIGN KEY (p_ID) REFERENCES PLANT(plant_ID),
  FOREIGN KEY (employee_id) REFERENCES GARDENER(employee_id)
);

CREATE TABLE HORICULTURE
(
  p_ID INT,
  course_id INT,
  PRIMARY KEY (p_ID, course_id),
  FOREIGN KEY (p_ID) REFERENCES PLANT(plant_ID),
  FOREIGN KEY (course_id) REFERENCES HORTICULTURE_CLASS(course_id)
);

CREATE TABLE TRAINING
(
  course_id INT,
  employee_id INT,
  PRIMARY KEY (course_id, employee_id),
  FOREIGN KEY (course_id) REFERENCES HORTICULTURE_CLASS(course_id),
  FOREIGN KEY (employee_id) REFERENCES GARDENER(employee_id)
);

CREATE TABLE LISTING
(
  p_ID INT,
  stall_number INT,
  PRIMARY KEY (p_ID, stall_number),
  FOREIGN KEY (p_ID) REFERENCES PLANT(plant_ID),
  FOREIGN KEY (stall_number) REFERENCES MARKET_STALLS(stall_number)
);

CREATE TABLE WORK_SCHEDULED
(
  garden_plot_id INT,
  employee_id INT,
  PRIMARY KEY (garden_plot_id, employee_id),
  FOREIGN KEY (garden_plot_id) REFERENCES GARDEN_PLOT(garden_plot_id),
  FOREIGN KEY (employee_id) REFERENCES GARDENER(employee_id)
);

CREATE TABLE PLANT_CATEGORY
(
  category VARCHAR(50),
  p_ID INT,
  PRIMARY KEY (category, p_ID),
  FOREIGN KEY (p_ID) REFERENCES PLANT(plant_ID)
);

CREATE TABLE PLANT_SEASONS_GROWING
(
  seasons_growing VARCHAR(20),
  p_ID INT,
  PRIMARY KEY (seasons_growing, p_ID),
  FOREIGN KEY (p_ID) REFERENCES PLANT(plant_ID)
);

CREATE TABLE GARDENER_ADDRESS
(
  address VARCHAR(200),
  employee_id INT,
  PRIMARY KEY (address, employee_id),
  FOREIGN KEY (employee_id) REFERENCES GARDENER(employee_id)
);

CREATE TABLE GARDENER_PHONE_NUMBER
(
  phone_number VARCHAR(20),
  employee_id INT,
  PRIMARY KEY (phone_number, employee_id),
  FOREIGN KEY (employee_id) REFERENCES GARDENER(employee_id)
);

CREATE TABLE HORTICULTURE_CLASS_TYPE
(
  type VARCHAR(50),
  course_id INT,
  PRIMARY KEY (type, course_id),
  FOREIGN KEY (course_id) REFERENCES HORTICULTURE_CLASS(course_id)
);

CREATE TABLE MARKET_STALLS_PAYMENT_METHOD
(
  payment_method VARCHAR(30),
  stall_number INT,
  PRIMARY KEY (payment_method, stall_number),
  FOREIGN KEY (stall_number) REFERENCES MARKET_STALLS(stall_number)
);

CREATE TABLE STALL_INVENTORY_PRODUCTS
(
  products VARCHAR(100),
  ,
  PRIMARY KEY (products, ),
  FOREIGN KEY () REFERENCES STALL_INVENTORY()
);

CREATE TABLE GARDEN_PLOT_ACTIVE_SEASON
(
  active_season VARCHAR(20),
  garden_plot_id INT,
  PRIMARY KEY (active_season, garden_plot_id),
  FOREIGN KEY (garden_plot_id) REFERENCES GARDEN_PLOT(garden_plot_id)
);

CREATE TABLE WATER_ALLOTMENT_WATER_AMMOUNT
(
  water_ammount DECIMAL(8,2),
  watering_frequency INT,
  PRIMARY KEY (water_ammount, watering_frequency),
  FOREIGN KEY (watering_frequency) REFERENCES WATER_ALLOTMENT(watering_frequency)
);
