<%@ page import="com.demo.services.HotelService" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String employeeId = request.getParameter("employee_id_");
    int hotelNum = Integer.valueOf(request.getParameter("hotel_num"));
    int chainId = Integer.valueOf(request.getParameter("chain_id"));

    String name = request.getParameter("name");
    int rating = Integer.valueOf(request.getParameter("rating"));
    String managerSin = request.getParameter("manager_sin");
    String contactEmail = request.getParameter("contact_email");
    String streetNumber = request.getParameter("address_street_number");
    String streetName = request.getParameter("address_street_name");
    String aptNumber = request.getParameter("address_street_apt_number");
    String city = request.getParameter("address_city");
    String province = request.getParameter("address_province");
    String postalCode = request.getParameter("address_postal_code");

    try {
        HotelService hotelService = new HotelService();

        hotelService.getHotelById(hotelNum, chainId);

        hotelService.updateHotel(hotelNum, chainId, rating, streetNumber, streetName, aptNumber, city, province, postalCode, contactEmail, managerSin, name);

    } catch (Exception e) {
        throw new RuntimeException(e);
    }

    // Redirect back with logged-in employee
    response.sendRedirect("employee-manage-hotels.jsp?employee_id=" + employeeId);
%>