<%@ page import="com.demo.services.RoomService" %>
<%@ page import="com.demo.objects.Room" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    int roomNum = Integer.parseInt(request.getParameter("room_num1"));
    int hotelNum = Integer.parseInt(request.getParameter("hotel_num"));
    int chainId = Integer.parseInt(request.getParameter("chain_id"));
    float price = Float.parseFloat(request.getParameter("price"));
    int capacity = Integer.parseInt(request.getParameter("capacity"));
    String viewType = request.getParameter("view_type");
    boolean isExtendable = Boolean.parseBoolean(request.getParameter("is_extendable"));
    String employeeId = request.getParameter("employee_id_");

    try {
        RoomService roomService = new RoomService();
        Room room = new Room(roomNum, hotelNum, chainId, price, capacity, viewType, isExtendable);
        roomService.createRoom(room);
    } catch (Exception e) {
        throw new RuntimeException(e);
    }

    response.sendRedirect("employee-manage-rooms.jsp?employee_id=" + employeeId);
%>