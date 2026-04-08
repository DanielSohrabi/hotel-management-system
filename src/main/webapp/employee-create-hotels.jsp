<%@ page import="com.demo.services.HotelService" %>
<%@ page import="com.demo.objects.Hotel" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    int hotelNum = Integer.parseInt(request.getParameter("hotel_num"));
    int chainId = Integer.parseInt(request.getParameter("chain_id"));
    int rating = Integer.parseInt(request.getParameter("rating"));
    String name = request.getParameter("name");
    String managerSin = request.getParameter("manager_sin");
    String contactEmail = request.getParameter("contact_email");
    String streetNumber = request.getParameter("address_street_number");
    String streetName = request.getParameter("address_street_name");
    String aptNumber = request.getParameter("address_street_apt_number");
    String city = request.getParameter("address_city");
    String province = request.getParameter("address_province");
    String postalCode = request.getParameter("address_postal_code");
    String employeeId = request.getParameter("employee_id_");

    try {
        HotelService hotelService = new HotelService();
        Hotel hotel = new Hotel(hotelNum, chainId, rating, streetNumber, streetName, aptNumber, city, province, postalCode, contactEmail, managerSin, name);
        hotelService.createHotel(hotel);
    } catch (Exception e) {
        throw new RuntimeException(e);
    }

    response.sendRedirect("employee-manage-hotels.jsp?employee_id=" + employeeId);
%>