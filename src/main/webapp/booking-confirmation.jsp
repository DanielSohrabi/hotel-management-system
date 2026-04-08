<%@ page import="com.demo.services.BookingService" %>
<%@ page import="java.awt.print.Book" %>
<%@ page import="com.demo.objects.Booking" %>
<%@ page import="java.sql.Date" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>


<%
    Integer chainId = Integer.valueOf(request.getParameter("chainId"));
    Integer hotelNum = Integer.valueOf(request.getParameter("hotelNum"));
    Integer customerId = Integer.valueOf(request.getParameter("customerId"));
    Integer roomNum = Integer.valueOf(request.getParameter("roomNum"));
    String hotelName = request.getParameter("hotelName");
    String price = request.getParameter("price");
    String startDate = request.getParameter("startDate");
    String endDate = request.getParameter("endDate");

    Booking booking = new Booking(null, Date.valueOf(startDate), Date.valueOf(endDate), customerId, roomNum, hotelNum, chainId);

    BookingService bookingService = new BookingService();
    Integer returnedBookingId = null;

    if (customerId != null) {
        try {
            returnedBookingId = bookingService.createBooking(booking);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
%>
<!DOCTYPE html>

    <html>
        <head>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        </head>
        <body>

            <%if (returnedBookingId != null) { %>

                <div class="container d-flex justify-content-center align-items-center vh-100">

                    <div class="card shadow p-5 text-center" style="max-width: 500px; width: 100%;">

                        <h2 class="text-success fw-bold mb-3">Booking Confirmed!</h2>
                        <p class="text-dark fs-5 mb-4">
                            Your room has been successfully reserved. <br>
                            <strong>Payment will be collected at the front desk when you arrive.</strong>
                        </p>

                        <div class="alert alert-secondary text-start mb-4">
                            <p class="mb-2"><strong>Hotel:</strong> <%= hotelName %></p>
                            <p class="mb-2"><strong>Room Number:</strong> <%= roomNum %></p>
                            <p class="mb-2"><strong>Check-In:</strong> <%= startDate %></p>
                            <p class="mb-2"><strong>Check-Out:</strong> <%= endDate %></p>
                            <hr>
                            <h4 class="mb-0 text-end text-success fw-bold">Total: $<%= price %></h4>
                        </div>

                        <a href="customer-dashboard.jsp?customer_id=<%= customerId %>" class="btn btn-primary w-100 fw-bold py-2">Return to Search</a>
                    </div>
                </div>

            <% } else { %>
                <div class="alert alert-danger" role="alert">
                    Booking Failed
                </div
            <%} %>

        </body>


    </html>
