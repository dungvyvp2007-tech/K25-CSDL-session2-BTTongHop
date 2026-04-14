use bt;
CREATE TABLE `book`(
	id_book CHAR(5) PRIMARY KEY,
    book_name VARCHAR(200) NOT NULL,
    quantity INT CHECK(quantity >= 0),
    price DECIMAL(10,2) default 5000
);

alter table `book`
add column NgayNhap date ;

create table `borrow_books`(
	borrow_id int primary key auto_increment,
    book_id CHAR(5),
    foreign key (book_id) references `book`(id_book),
    borrow_date timestamp default current_timestamp
);