# Blinkit Quick-Commerce Order Placement & Status Tracking

A full-stack Java web application built with **Spring MVC**, **Hibernate ORM**, **MySQL**, and **JSP** simulating a 10-minute quick-commerce checkout and live delivery tracker.

## Architecture
- **Controller Layer (`OrderController`)**: Handles HTTP requests (`@GetMapping`, `@PostMapping`) and form binding (`@ModelAttribute`).
- **Service Layer (`OrderService`)**: Validates customer details, generates unique `BLKxxxx` Order IDs, and manages transaction boundaries (`@Transactional`).
- **DAO Layer (`OrderDao`)**: Performs Hibernate `SessionFactory` persistence and retrieval operations.
- **Entity Layer (`BlinkitOrder`)**: Maps Java objects to the MySQL `BLINKIT_ORDERS` table using JPA annotations.

## Tech Stack
Java 17 | Spring MVC 5 | Hibernate 5 | MySQL 8 | Maven | Apache Tomcat 9 | JSP / JSTL
