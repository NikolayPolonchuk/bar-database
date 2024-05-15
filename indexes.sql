-- Индекс для ускорения обработки заказов
CREATE INDEX ON bar.Orders(order_time);

-- Индексы для ускорения работы с информацией по сотрудникам
CREATE INDEX ON bar.Tips(staff_id);
CREATE INDEX ON bar.Salaries(staff_id);
CREATE INDEX ON bar.Staff(job);
CREATE INDEX ON bar.Staff(staff_id);
CREATE INDEX ON bar.Orders(staff_id);

-- Индексы для ускорения работы со складом
CREATE INDEX ON bar.Storage(item_id);
CREATE INDEX ON bar.Storage(invert_date);
