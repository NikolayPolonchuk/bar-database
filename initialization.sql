CREATE SCHEMA bar;

CREATE TABLE bar.Staff (
	staff_id SERIAL PRIMARY KEY,
	full_name VARCHAR(255) NOT NULL,
	birthday_date DATE NOT NULL,
	job VARCHAR NOT NULL,
	recruit_time DATE NOT NULL,
	fire_time DATE DEFAULT '9999-12-31'
);

CREATE TABLE bar.Salaries (
	staff_id INTEGER REFERENCES bar.Staff(staff_id),
	month DATE DEFAULT NOW(),
	salary INTEGER CHECK (salary > 0),
	PRIMARY KEY (staff_id)
);

CREATE TABLE bar.Tips (
	staff_id INTEGER REFERENCES bar.Staff(staff_id),
	tip_date DATE DEFAULT NOW(),
	tip_size INTEGER CHECK (tip_size > 0),
	PRIMARY KEY (staff_id)
);

CREATE TABLE bar.Storage (
	item_id SERIAL PRIMARY KEY,
	item_name VARCHAR(255) NOT NULL,
	item_count INTEGER CHECK (item_count >= 0),
	invert_date DATE DEFAULT NOW()
);

CREATE TABLE bar.Menu (
	drink_id INTEGER REFERENCES bar.Storage(item_id),
	dr_name VARCHAR(255) NOT NULL,
	dr_cost INTEGER CHECK (dr_cost > 0),
	PRIMARY KEY(drink_id)
);

CREATE TABLE bar.Orders (
	order_id SERIAL PRIMARY KEY,
	staff_id INTEGER REFERENCES bar.Staff(staff_id),
	order_time DATE DEFAULT NOW()
);

CREATE TABLE bar.OrdersxMenu (
	order_id INTEGER REFERENCES bar.Orders(order_id),
	drink_id INTEGER REFERENCES bar.Menu(drink_id),
	dr_num INTEGER CHECK (dr_num > 0),
	PRIMARY KEY(order_id, drink_id)
);




