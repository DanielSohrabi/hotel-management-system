<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.demo.Employee" %>
<%@ page import="com.demo.EmployeeService" %>
<%@ page import="com.demo.Customer" %>
<%@ page import="com.demo.CustomerService" %>
<%@ page import="com.demo.Room" %>
<%@ page import="com.demo.RoomService" %>
<%@ page import="com.demo.Renting" %>
<%@ page import="com.demo.RentingService" %>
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
</head>
<body>

<h1>Create Renting</h1>

<% if (!message.equals("")) { %>
<p><%= message %></p>
<% } %>

<form method="post" action="employee-renting-direct.jsp?employee_id=<%= employeeId %>">

  <label for="customer_id">Customer:</label>
  <select name="customer_id" id="customer_id">
    <% for (Customer customer : customers) { %>
    <option value="<%= customer.getCustomerId() %>"><%= customer.getFullName() %></option>
    <% } %>
  </select>
  <br><br>

  <label for="room_num">Room:</label>
  <select name="room_num" id="room_num">
    <% for (Room room : rooms) { %>
    <option value="<%= room.getRoomNum() %>">Room <%= room.getRoomNum() %> - <%= room.getViewType() %> - $<%= room.getPrice() %></option>
    <% } %>
  </select>
  <br><br>

  <label for="start_date">Check In:</label>
  <input type="date" name="start_date" id="start_date" />
  <br><br>

  <label for="end_date">Check Out:</label>
  <input type="date" name="end_date" id="end_date" />
  <br><br>

  <label for="payment_method">Payment Method:</label>
  <select name="payment_method" id="payment_method">
    <option value="Credit">Credit</option>
    <option value="Debit">Debit</option>
  </select>
  <br><br>

  <button type="submit">Rent</button>
</form>

</body>
</html>