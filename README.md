# e-Hotels — Full-Stack Hotel Management System
 
A full-stack hotel booking and property management web application built with **Java**, **JSP**, **Bootstrap/jQuery**, and **PostgreSQL**. It supports real-time room availability search and booking for customers alongside front-desk check-in, walk-in rentals, CRUD management, SQL views, indexes, triggers, and analytics for hotel staff.
 
## Key Features
 
- **Customer Booking & Portal**
  - Search available rooms across hotel chains, locations/areas, star categories, room capacities, prices, and date ranges.
  - Complete room reservations with booking confirmation workflows (`booking-confirmation.jsp`, `customer-dashboard.jsp`).
- **Front-Desk Operations (Check-In & Walk-In Rentings)**
  - Convert existing bookings into active room rentings upon customer check-in (`employee-renting.jsp`).
  - Handle walk-in guests directly by creating a renting without a prior reservation (`employee-renting-direct.jsp`).
  - Record customer payments for rentings.
- **Staff & Inventory Management**
  - Employee authentication and role-based dashboard (`employee-login.jsp`, `employee-dashboard.jsp`).
  - Full create, read, update, and delete (CRUD) workflows for **customers**, **employees**, **hotels**, and **rooms**.
- **Reporting, Views & Data Integrity**
  - Database views, indexes, triggers, and analytical queries (`statistics.jsp`, `AnalyticsService.java`, and `sql/` scripts) to support availability summaries, capacity metrics, and business rules.
 
## Tech Stack
 
- **Backend:** Java, Jakarta/Java EE (JSP, `web.xml`, `persistence.xml`, `beans.xml`), Maven (`pom.xml`)
- **Frontend:** JSP, HTML/CSS, Bootstrap, jQuery
- **Database:** PostgreSQL (`org.postgresql` JDBC driver)
- **SQL Scripts:** `ddl.sql`, `views.sql`, `indexes.sql`, `triggers.sql`, `queries.sql`
