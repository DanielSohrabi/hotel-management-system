<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.demo.objects.Booking" %>
<%@ page import="com.demo.services.BookingService" %>
<%@ page import="com.demo.objects.Renting" %>
<%@ page import="com.demo.services.RentingService" %>
<%@ page import="com.demo.objects.RentingBooking" %>
<%@ page import="com.demo.services.RentingBookingService" %>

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
    <link rel="stylesheet" href="assets/bootstrap/css/bootstrap.min.css">
</head>
<body>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6 col-lg-4 text-start">

            <h1 class="text-center">Create Renting</h1>

            <% if (!message.equals("")) { %>
            <div class="alert alert-success alert-dismissible my-3" role="alert"><%= message %></div>
            <% } %>

            <form method="post" action="employee-renting.jsp?booking_id=<%= bookingId %>&employee_id=<%= employeeId %>">

                <div class="mb-3">
                    <label for="payment_method" class="form-label">Payment Method:</label>
                    <select name="payment_method" id="payment_method" class="form-select">
                        <option value="Credit">Credit</option>
                        <option value="Debit">Debit</option>
                    </select>
                </div>

                <button class="btn btn-dark w-100" type="submit">Rent</button>
            </form>

        </div>
    </div>
</div>


</body>
</html>

<script src="assets/bootstrap/js/bootstrap.min.js"></script>