<%@ page import="com.demo.services.CustomerService" %>
<%@ page import="com.demo.services.EmployeeService" %>
<%@ page import="com.demo.services.HotelService" %>
<%@ page import="com.demo.objects.Employee" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String employeeId = request.getParameter("employee_id_");
    int hotelNum = Integer.valueOf(request.getParameter("hotel_num"));
    int chainId = Integer.valueOf(request.getParameter("chain_id"));

    try {
        EmployeeService employeeService = new EmployeeService();
        Employee employee = employeeService.getEmployeeById(employeeId);

        if (!(employee.getHotelNum() == hotelNum && employee.getChainId() == chainId)) {
            HotelService hotelService  = new HotelService();
            hotelService.deleteHotel(hotelNum, chainId);
        }


    } catch (Exception e) {
        throw new RuntimeException(e);
    }

    response.sendRedirect("employee-manage-hotels.jsp?employee_id=" + employeeId);
%>