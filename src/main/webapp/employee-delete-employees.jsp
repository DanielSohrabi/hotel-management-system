<%@ page import="com.demo.CustomerService" %>
<%@ page import="com.demo.EmployeeService" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String employeeId = request.getParameter("employee_id");

    try {
        EmployeeService employeeService = new EmployeeService();

        employeeService.deleteEmployeeById(employeeId);
    } catch (Exception e) {
        throw new RuntimeException(e);
    }

    response.sendRedirect("employee-manage-employees.jsp?employee_id=" + employeeId);
%>