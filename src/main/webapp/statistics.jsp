<%@ page import="com.demo.objects.RoomsByArea" %>
<%@ page import="java.util.List" %>
<%@ page import="com.demo.services.AnalyticsService" %>
<%@ page import="com.demo.objects.HotelCapacity" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>


<%
    List<RoomsByArea> roomsByArea = null;
    AnalyticsService analyticsService = new AnalyticsService();
    try {
        roomsByArea = analyticsService.getAvailableRoomsByArea();
    } catch (Exception e) {
        e.printStackTrace();
    }

    List<HotelCapacity> hotelCapacity = null;
    try {
        hotelCapacity = analyticsService.getHotelCapacity();
    } catch (Exception e) {
        e.printStackTrace();
    }

%>
<!DOCTYPE html>
    <html>
        <head>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        </head>
        <body>
        <div class="container text-center mt-5">
            <div class="row mb-4">
                <h1>E-Hotels Statistics</h1>
                <div>
                    <a href="customer-dashboard.jsp?customer_id=<%= request.getParameter("customer_id") %>" class="btn btn-dark btn-sm fw-bold shadow-sm" >Back to Search</a>
                </div>
            </div>
            <div class="row justify-content-center">
                <div class="col-md-5 mx-auto">
                    <h3>Rooms by Area</h3>
                    <table class="table table-striped text-center">
                        <thead>
                        <tr>
                            <th scope="col">Area</th>
                            <th scope="col">Number of Rooms</th>
                        </tr>
                        </thead>
                        <tbody>
                        <% if (roomsByArea != null) {
                            for (RoomsByArea r : roomsByArea) { %>
                        <tr>
                            <td><%= r.getArea() %></td>
                            <td><%= r.getTotalAvailableRooms() %></td>
                        </tr>
                        <%  }
                        } %>
                        </tbody>
                    </table>
                </div>
                <div class="col-md-5 mx-auto">
                    <h3>Hotel Total People Capacity</h3>
                    <table class="table table-striped text-center">
                        <thead>
                        <tr>
                            <th scope="col">Hotel</th>
                            <th scope="col">Capacity</th>
                        </tr>
                        </thead>
                        <tbody>
                        <% if (hotelCapacity != null) {
                            for (HotelCapacity h : hotelCapacity) { %>
                        <tr>
                            <td><%= h.getName() %></td>
                            <td><%= h.getTotalCapacity() %></td>
                        </tr>
                        <%  }
                        } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
        </body>
    </html>
