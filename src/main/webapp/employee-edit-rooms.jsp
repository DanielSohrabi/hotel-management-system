<%@ page import="com.demo.services.RoomService" %>
<%@ page import="com.demo.objects.Room" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String employeeId = request.getParameter("employee_id_");
    int roomNum = Integer.valueOf(request.getParameter("room_num"));
    int hotelNum = Integer.valueOf(request.getParameter("hotel_num"));
    int chainId = Integer.valueOf(request.getParameter("chain_id"));

    float price = Float.valueOf(request.getParameter("price"));
    int capacity = Integer.valueOf(request.getParameter("capacity"));
    String viewType = request.getParameter("view_type");
    boolean isExtendable = Boolean.parseBoolean(request.getParameter("is_extendable"));

    try {
        RoomService roomService = new RoomService();

        Room updatedRoom = new Room(roomNum, hotelNum, chainId, price, capacity, viewType, isExtendable);

        roomService.updateRoom(updatedRoom);

    } catch (Exception e) {
        throw new RuntimeException(e);
    }

    response.sendRedirect("employee-manage-rooms.jsp?employee_id=" + employeeId);
%>