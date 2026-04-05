create database productsystem;
create table product (
    product_id serial primary key ,
    product_name varchar(100) not null ,
    category varchar(150)
);
create table orders (
    order_id serial primary key ,
    quantity int ,
    total_price int ,
    product_id int,
    foreign key (product_id)references product(product_id)
);
INSERT INTO product (product_name, category) VALUES
            ('Laptop Dell', 'Electronics'),
            ('IPhone 15', 'Electronics'),
            ('Bàn học gỗ', 'Furniture'),
            ('Ghế xoay', 'Furniture');
INSERT INTO orders (product_id, quantity, total_price) VALUES
            (1, 2, 2200),
            (2, 3, 3300),
            (3, 5, 2500),
            (4, 4, 1600),
            (1, 1, 1100);

select *
from product
where category = 'Electronics';
select *
from product p
join orders o
on p.product_id = o.product_id;
select p.category,  count(*)
from product p
join orders o on p.product_id = o.product_id
group by p.category ;
SELECT p.category,
       SUM(o.total_price) AS total_sales,
       SUM(o.quantity) AS total_quantity
FROM product p
         JOIN orders o ON p.product_id = o.product_id
GROUP BY p.category
HAVING SUM(o.total_price) > 2000
ORDER BY total_sales DESC;

