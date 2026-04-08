<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.demo.objects.Employee" %>
<%@ page import="com.demo.services.EmployeeService" %>
<%@ page import="com.demo.objects.Booking" %>
<%@ page import="com.demo.services.BookingService" %>
<%@ page import="com.demo.services.RentingBookingService" %>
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
  <link rel="stylesheet" href="assets/bootstrap/css/bootstrap.min.css">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
  <div class="container">
    <a class="navbar-brand text-white" href="employee-dashboard.jsp?employee_id=<%= employeeId %>">Employee Dashboard</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarText">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarText">
      <ul class="navbar-nav me-auto mb-2 mb-lg-0">

        <li class="nav-item">
          <a class="nav-link active text-white" href="employee-manage-customers.jsp?employee_id=<%= employeeId %>">Manage Customers</a>
        </li>
        <li class="nav-item">
          <a class="nav-link active text-white" href="employee-manage-employees.jsp?employee_id=<%= employeeId %>">Manage Employees</a>
        </li>
        <li class="nav-item">
          <a class="nav-link active text-white" href="employee-manage-hotels.jsp?employee_id=<%= employeeId %>">Manage Hotels</a>
        </li>
        <li class="nav-item">
          <a class="nav-link active text-white" href="employee-manage-rooms.jsp?employee_id=<%= employeeId %>">Manage Rooms</a>
        </li>

      </ul>

    </div>
  </div>
</nav>

<div class="m-5 d-flex justify-content-between align-items-center">
<h1>Bookings for Hotel <%= employee.getHotelNum() %></h1>
<button type="button" class="btn btn-dark" onclick="goToDirectRent(<%= employeeId %>)">New Renting (No Booking)</button>
  <a href="employee-login.jsp" type="button" class="btn btn-dark">Log Out</a>
</div>

<div class="cards mx-3 justify-content-center align-items-center ">
  <%
    for (Booking booking : bookings) {
      boolean isRented = rentingBookingService.isBookingRented(booking.getBookingId());
  %>

  <div class="card" style="width: 18rem;">
    <img src="..." class="card-img-top" alt="...">
    <div class="card-body">
      <h5 class="card-title">Booking #<%= booking.getBookingId() %></h5>
      <p><strong>Customer ID:</strong> <%= booking.getCustomerId() %></p>
      <p><strong>Room:</strong> <%= booking.getRoomNum() %></p>
      <p><strong>Check In:</strong> <%= booking.getStartDate() %></p>
      <p><strong>Check Out:</strong> <%= booking.getEndDate() %></p>
      <% if (!isRented) { %>
      <button type="button" class="btn btn-dark" onclick="goToDashboard(<%= booking.getBookingId() %>, '<%= employeeId %>')">Rent</button>
      <% } else { %>
      <p>Already Rented</p>
      <% } %>
    </div>
  </div>
  <%
    }
  %>
</div>

</body>
</html>


<script src="assets/bootstrap/js/bootstrap.min.js"></script>

<script>
  function goToDirectRent(employee_id) {
    window.location.href='employee-renting-direct.jsp?employee_id=' + employee_id;
  }

  function goToDashboard(booking_id, employee_id) {
    window.location.href = "employee-renting.jsp?booking_id=" + booking_id + "&employee_id=" + employee_id;
  }
</script>