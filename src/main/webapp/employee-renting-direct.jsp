<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.demo.objects.Employee" %>
<%@ page import="com.demo.services.EmployeeService" %>
<%@ page import="com.demo.objects.Customer" %>
<%@ page import="com.demo.services.CustomerService" %>
<%@ page import="com.demo.objects.Room" %>
<%@ page import="com.demo.services.RoomService" %>
<%@ page import="com.demo.objects.Renting" %>
<%@ page import="com.demo.services.RentingService" %>
<%@ page import="java.util.List" %>
<%@ page import="java.sql.Date" %>

<%
  String employeeId = request.getParameter("employee_id");
  String message = "";

  EmployeeService employeeService = new EmployeeService();
  Employee employee = employeeService.getEmployeeById(employeeId);

  CustomerService customerService = new CustomerService();
  List<Customer> customers = customerService.getCustomers();

  RoomService roomService = new RoomService();
  List<Room> rooms = roomService.getRoomsByHotel(employee.getHotelNum(), employee.getChainId());

  String paymentMethod = request.getParameter("payment_method");

  if (paymentMethod != null) {
    String customerId = request.getParameter("customer_id");
    String startDate = request.getParameter("start_date");
    String endDate = request.getParameter("end_date");
    String roomNum = request.getParameter("room_num");

    RentingService rentingService = new RentingService();
    Renting renting = new Renting(
            true,
            Date.valueOf(startDate),
            Date.valueOf(endDate),
            employeeId,
            Integer.parseInt(customerId),
            Integer.parseInt(roomNum),
            employee.getHotelNum(),
            employee.getChainId()
    );

    int rentingId = rentingService.createRenting(renting);
    message = "Renting #" + rentingId + " successfully created!";
  }
%>

<!DOCTYPE html>
<html>
<head>
  <title>Create Renting</title>
  <link rel="stylesheet" href="assets/bootstrap/css/bootstrap.min.css">
</head>
<body>


<div class="container my-5">
  <div class="row justify-content-center">
    <div class="col-md-6 col-lg-4 text-start">

      <h1 class="text-center">Create Renting</h1>

      <% if (!message.equals("")) { %>
      <div class="alert alert-success alert-dismissible my-3" role="alert">
        <%= message %>
      </div>

      <% } %>

      <form method="post" action="employee-renting-direct.jsp?employee_id=<%= employeeId %>">

        <div class="mb-3">
          <label for="customer_id" class="form-label">Customer:</label>
          <select name="customer_id" id="customer_id" class="form-select">
            <% for (Customer customer : customers) { %>
            <option value="<%= customer.getCustomerId() %>"><%= customer.getFullName() %></option>
            <% } %>
          </select>
        </div>

        <div class="mb-3">
          <label for="room_num" class="form-label">Room:</label>
          <select name="room_num" id="room_num" class="form-select">
            <% for (Room room : rooms) { %>
            <option value="<%= room.getRoomNum() %>">Room <%= room.getRoomNum() %> - <%= room.getViewType() %> - $<%= room.getPrice() %></option>
            <% } %>
          </select>
        </div>

        <div class="mb-3">
          <label for="start_date" class="form-label">Check In:</label>
          <input type="date" name="start_date" id="start_date" class="form-control" />
        </div>

        <div class="mb-3">
          <label for="end_date" class="form-label">Check Out:</label>
          <input type="date" name="end_date" id="end_date" class="form-control" />
        </div>

        <div class="mb-3">
          <label for="payment_method" class="form-label">Payment Method:</label>
          <select name="payment_method" id="payment_method" class="form-select">
            <option value="Credit">Credit</option>
            <option value="Debit">Debit</option>
          </select>
        </div>

        <button class="btn btn-dark w-100" type="submit">Rent</button>
        <a class="btn btn-secondary w-100 mt-2" href="employee-dashboard.jsp?employee_id=<%= employeeId %>">Back</a>
      </form>

    </div>
  </div>
</div>


</body>
</html>




<script src="assets/bootstrap/js/bootstrap.min.js"></script>