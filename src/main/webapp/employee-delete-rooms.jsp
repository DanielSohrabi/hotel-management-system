<%@ page import="com.demo.services.CustomerService" %>
<%@ page import="com.demo.services.EmployeeService" %>
<%@ page import="com.demo.services.HotelService" %>
<%@ page import="com.demo.services.RoomService" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String employeeId = request.getParameter("employee_id_");
    int hotelNum = Integer.valueOf(request.getParameter("hotel_num"));
    int chainId = Integer.valueOf(request.getParameter("chain_id"));
    int roomNum = Integer.valueOf(request.getParameter("room_num"));

    try {
        RoomService roomService = new RoomService();

        roomService.deleteRoom(roomNum, hotelNum, chainId);
    } catch (Exception e) {
        throw new RuntimeException(e);
    }

    response.sendRedirect("employee-manage-rooms.jsp?employee_id=" + employeeId);
%>