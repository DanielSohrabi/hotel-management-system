<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.demo.Booking" %>
<%@ page import="com.demo.BookingService" %>
<%@ page import="com.demo.Renting" %>
<%@ page import="com.demo.RentingService" %>
<%@ page import="com.demo.RentingBooking" %>
<%@ page import="com.demo.RentingBookingService" %>

<%
    String bookingId = request.getParameter("booking_id");
    String employeeId = request.getParameter("employee_id");
    String paymentMethod = request.getParameter("payment_method");
    String message = "";

    if (paymentMethod != null) {
        BookingService bookingService = new BookingService();
        Booking booking = bookingService.getBookingById(Integer.parseInt(bookingId));

        RentingService rentingService = new RentingService();
        Renting renting = new Renting(
                true,
                booking.getStartDate(),
                booking.getEndDate(),
                employeeId,
                booking.getCustomerId(),
                booking.getRoomNum(),
                booking.getHotelNum(),
                booking.getChainId()
        );

        int rentingId = rentingService.createRenting(renting);

        RentingBookingService rentingBookingService = new RentingBookingService();
        RentingBooking rentingBooking = new RentingBooking(Integer.parseInt(bookingId), rentingId);
        message = rentingBookingService.createRentingBooking(rentingBooking);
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

<form method="post" action="employee-renting.jsp?booking_id=<%= bookingId %>&employee_id=<%= employeeId %>">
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