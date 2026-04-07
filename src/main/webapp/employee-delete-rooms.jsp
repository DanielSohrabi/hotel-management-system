<%@ page import="com.demo.CustomerService" %>
<%@ page import="com.demo.EmployeeService" %>
<%@ page import="com.demo.HotelService" %>
<%@ page import="com.demo.RoomService" %>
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

    response.sendRedirect("employee-manage-employees.jsp?employee_id=" + employeeId);
%>