create database book_worm;
use book_worm;

create table authors (
    author_id int auto_increment primary key,
    full_name char(50) not null,
    birth_year int,
    nationality varchar(50)
);

create table books (
    id int primary key auto_increment,
    book_name char(150) not null,
    category varchar(100),
    author_id int,
    price decimal(10,2) not null default 0 check (price >= 0),
    publish_year int,
        foreign key (author_id)
        references authors(author_id)
);

create table customers (
    id int auto_increment primary key,
    full_name char(50) not null,
    email char(50) unique not null,
    phone char(10) unique not null,
    registration_date timestamp default current_timestamp
);