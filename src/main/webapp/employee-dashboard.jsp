<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.demo.Employee" %>
<%@ page import="com.demo.EmployeeService" %>
<%@ page import="com.demo.Booking" %>
<%@ page import="com.demo.BookingService" %>
<%@ page import="com.demo.RentingBookingService" %>
<%@ page import="java.util.List" %>

<%
  String employeeId = request.getParameter("employee_id");

  EmployeeService employeeService = new EmployeeService();
  Employee employee = employeeService.getEmployeeById(employeeId);

  BookingService bookingService = new BookingService();
  List<Booking> bookings = bookingService.getBookingsByHotel(employee.getHotelNum(), employee.getChainId());

  RentingBookingService rentingBookingService = new RentingBookingService();
%>

<!DOCTYPE html>
<html>
<head>
  <title>Bookings</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      padding: 20px;
    }
    h1 {
      margin-bottom: 20px;
    }
    .cards {
      display: flex;
      flex-wrap: wrap;
      gap: 16px;
    }
    .card {
      border: 1px solid #ccc;
      border-radius: 8px;
      padding: 16px;
      width: 250px;
      box-shadow: 2px 2px 6px rgba(0,0,0,0.1);
    }
    .card h3 {
      margin-top: 0;
    }
    .card p {
      margin: 4px 0;
    }
  </style>
</head>
<body>

<h1>Bookings for Hotel <%= employee.getHotelNum() %></h1>
<button onclick="goToDirectRent(<%= employeeId %>">New Renting (No Booking)</button>

<div class="cards">
  <%
    for (Booking booking : bookings) {
      boolean isRented = rentingBookingService.isBookingRented(booking.getBookingId());
  %>
  <div class="card">
    <h3>Booking #<%= booking.getBookingId() %></h3>
    <p><strong>Customer ID:</strong> <%= booking.getCustomerId() %></p>
    <p><strong>Room:</strong> <%= booking.getRoomNum() %></p>
    <p><strong>Check In:</strong> <%= booking.getStartDate() %></p>
    <p><strong>Check Out:</strong> <%= booking.getEndDate() %></p>
    <% if (!isRented) { %>
    <button onclick="goToDashboard(<%= booking.getBookingId() %>, '<%= employeeId %>')">Rent</button>
    <% } else { %>
    <p>Already Rented</p>
    <% } %>
  </div>
  <%
    }
  %>
</div>

</body>
</html>

<script>
  function goToDirectRent(employee_id) {
    window.location.href='employee-renting-direct.jsp?employee_id=' + employee_id;
  }

  function goToDashboard(booking_id, employee_id) {
    window.location.href = "employee-renting.jsp?booking_id=" + booking_id + "&employee_id=" + employee_id;
  }
</script>