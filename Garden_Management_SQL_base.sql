CREATE TABLE PLANT
(
  ID INT NOT NULL,
  latin_name INT NOT NULL,
  colloquial_name INT,
  elevation INT NOT NULL,
  percipitation INT NOT NULL,
  sunlight INT NOT NULL,
  num_harvests INT,
  PRIMARY KEY (ID)
);

CREATE TABLE STALL_INVENTORY
(
);

CREATE TABLE MARKET_STALLS
(
  name INT NOT NULL,
  stall_number INT NOT NULL,
  street_num INT NOT NULL,
  street_name INT NOT NULL,
  city INT NOT NULL,
  state INT NOT NULL,
  country INT NOT NULL,
  zip INT NOT NULL,
  ,
  PRIMARY KEY (stall_number),
  FOREIGN KEY () REFERENCES STALL_INVENTORY(),
  UNIQUE (street_num),
  UNIQUE (street_name),
  UNIQUE (city),
  UNIQUE (state),
  UNIQUE (country),
  UNIQUE (zip)
);

CREATE TABLE WATER_ALLOTMENT
(
  watering_frequency INT NOT NULL,
  ID INT NOT NULL,
  PRIMARY KEY (watering_frequency),
  FOREIGN KEY (ID) REFERENCES PLANT(ID)
);

CREATE TABLE GARDENER
(
  employee_id INT NOT NULL,
  first_name INT NOT NULL,
  middle_name INT NOT NULL,
  last_name INT NOT NULL,
  salary INT NOT NULL,
  house_number INT NOT NULL,
  street_name INT NOT NULL,
  appartment_num INT,
  city INT NOT NULL,
  country INT NOT NULL,
  zip_code INT NOT NULL,
  date_of_birth INT NOT NULL,
  schedule INT NOT NULL,
  stall_number INT NOT NULL,
  watering_frequency INT NOT NULL,
  PRIMARY KEY (employee_id),
  FOREIGN KEY (stall_number) REFERENCES MARKET_STALLS(stall_number),
  FOREIGN KEY (watering_frequency) REFERENCES WATER_ALLOTMENT(watering_frequency)
);

CREATE TABLE HORTICULTURE_CLASS
(
  course_id INT NOT NULL,
  title INT NOT NULL,
  university INT,
  course_id INT NOT NULL,
  PRIMARY KEY (course_id),
  FOREIGN KEY (course_id) REFERENCES HORTICULTURE_CLASS(course_id) // warning: circular dependency detected
);

CREATE TABLE GARDEN_PLOT
(
  minimum_gardeners_needed INT NOT NULL,
  garden_plot_id INT NOT NULL,
  ID INT NOT NULL,
  PRIMARY KEY (garden_plot_id),
  FOREIGN KEY (ID) REFERENCES PLANT(ID)
);

CREATE TABLE CARETAKER
(
  ID INT NOT NULL,
  employee_id INT NOT NULL,
  PRIMARY KEY (ID, employee_id),
  FOREIGN KEY (ID) REFERENCES PLANT(ID),
  FOREIGN KEY (employee_id) REFERENCES GARDENER(employee_id)
);

CREATE TABLE HORICULTURE
(
  ID INT NOT NULL,
  course_id INT NOT NULL,
  PRIMARY KEY (ID, course_id),
  FOREIGN KEY (ID) REFERENCES PLANT(ID),
  FOREIGN KEY (course_id) REFERENCES HORTICULTURE_CLASS(course_id)
);

CREATE TABLE TRAINING
(
  course_id INT NOT NULL,
  employee_id INT NOT NULL,
  PRIMARY KEY (course_id, employee_id),
  FOREIGN KEY (course_id) REFERENCES HORTICULTURE_CLASS(course_id),
  FOREIGN KEY (employee_id) REFERENCES GARDENER(employee_id)
);

CREATE TABLE LISTING
(
  ID INT NOT NULL,
  stall_number INT NOT NULL,
  PRIMARY KEY (ID, stall_number),
  FOREIGN KEY (ID) REFERENCES PLANT(ID),
  FOREIGN KEY (stall_number) REFERENCES MARKET_STALLS(stall_number)
);

CREATE TABLE WORK_SCHEDULED
(
  garden_plot_id INT NOT NULL,
  employee_id INT NOT NULL,
  PRIMARY KEY (garden_plot_id, employee_id),
  FOREIGN KEY (garden_plot_id) REFERENCES GARDEN_PLOT(garden_plot_id),
  FOREIGN KEY (employee_id) REFERENCES GARDENER(employee_id)
);

CREATE TABLE PLANT_CATEGORY
(
  category INT NOT NULL,
  ID INT NOT NULL,
  PRIMARY KEY (category, ID),
  FOREIGN KEY (ID) REFERENCES PLANT(ID)
);

CREATE TABLE PLANT_SEASONS_GROWING
(
  seasons_growing INT NOT NULL,
  ID INT NOT NULL,
  PRIMARY KEY (seasons_growing, ID),
  FOREIGN KEY (ID) REFERENCES PLANT(ID)
);

CREATE TABLE GARDENER_ADDRESS
(
  address INT NOT NULL,
  employee_id INT NOT NULL,
  PRIMARY KEY (address, employee_id),
  FOREIGN KEY (employee_id) REFERENCES GARDENER(employee_id)
);

CREATE TABLE GARDENER_PHONE_NUMBER
(
  phone_number INT NOT NULL,
  employee_id INT NOT NULL,
  PRIMARY KEY (phone_number, employee_id),
  FOREIGN KEY (employee_id) REFERENCES GARDENER(employee_id)
);

CREATE TABLE HORTICULTURE_CLASS_TYPE
(
  type INT NOT NULL,
  course_id INT NOT NULL,
  PRIMARY KEY (type, course_id),
  FOREIGN KEY (course_id) REFERENCES HORTICULTURE_CLASS(course_id)
);

CREATE TABLE MARKET_STALLS_PAYMENT_METHOD
(
  payment_method INT NOT NULL,
  stall_number INT NOT NULL,
  PRIMARY KEY (payment_method, stall_number),
  FOREIGN KEY (stall_number) REFERENCES MARKET_STALLS(stall_number)
);

CREATE TABLE STALL_INVENTORY_PRODUCTS
(
  products INT NOT NULL,
  ,
  PRIMARY KEY (products, ),
  FOREIGN KEY () REFERENCES STALL_INVENTORY()
);

CREATE TABLE GARDEN_PLOT_ACTIVE_SEASON
(
  active_season INT NOT NULL,
  garden_plot_id INT NOT NULL,
  PRIMARY KEY (active_season, garden_plot_id),
  FOREIGN KEY (garden_plot_id) REFERENCES GARDEN_PLOT(garden_plot_id)
);

CREATE TABLE WATER_ALLOTMENT_WATER_AMMOUNT
(
  water_ammount INT NOT NULL,
  watering_frequency INT NOT NULL,
  PRIMARY KEY (water_ammount, watering_frequency),
  FOREIGN KEY (watering_frequency) REFERENCES WATER_ALLOTMENT(watering_frequency)
);
