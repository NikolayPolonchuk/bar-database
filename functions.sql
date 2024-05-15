-- Функция, возвращающая стоимость заказов за нужный срок
CREATE OR REPLACE FUNCTION sum_orders_cost(stard_date DATE, end_date DATE)
RETURNS INTEGER AS $$
DECLARE
	orders_sum INTEGER;
BEGIN
	SELECT SUM(dr_cost * dr_num)
	INTO orders_sum
	FROM bar.OrdersxMenu
	INNER JOIN bar.Orders ON bar.OrdersxMenu.order_id = bar.Orders.order_id
	INNER JOIN bar.Menu ON bar.OrdersxMenu.drink_id = bar.Menu.drink_id
	WHERE bar.Orders.order_time BETWEEN start_date AND end_date;
	
	RETURN orders_sum;
END;
$$
LANGUAGE plpgsql;


-- Функция, добавляющая нового сотрудника:
CREATE OR REPLACE FUNCTION add_new_staff(
	n_full_name VARCHAR(255),
	n_birthday_date DATE,
	n_job VARCHAR
)
RETURNS VOID AS $$
DECLARE
	new_staff_id INTEGER;
BEGIN
	SELECT MAX(staff_id) INTO new_staff_id FROM bar.Staff;
  	INSERT INTO bar.Staff (staff_id, full_name, birthday_date, job, recruit_time)
	VALUES (new_staff_id, n_full_name, n_birthday_date, job, NOW());
END;
$$
LANGUAGE plpgsql;


-- Функция, выдающая количество заказанного пива
CREATE OR REPLACE FUNCTION safe_water_drink_beer()
RETURNS INTEGER AS $$
DECLARE
	beer_count INTEGER;
BEGIN
	SELECT SUM(dr_num)
	INTO beer_count
	FROM bar.OrdersxMenu
	INNER JOIN bar.Orders ON bar.Orders.order_id = bar.OrdersxMenu.order_id
	INNER JOIN bar.Menu ON bar.OrdersxMenu.drink_id = bar.Menu.drink_id
	WHERE bar.Menu.dr_name LIKE '%Пиво%';
	
	RETURN beer_count;
END;
$$
LANGUAGE plpgsql;
