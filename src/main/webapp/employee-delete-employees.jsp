<%@ page import="com.demo.services.CustomerService" %>
<%@ page import="com.demo.services.EmployeeService" %>
<%@ page import="java.util.Objects" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String employeeIdToDel = request.getParameter("employee_id_");
    String employeeId = request.getParameter("employee_id");


    if (!Objects.equals(employeeId, employeeIdToDel)) {
        try {
            EmployeeService employeeService = new EmployeeService();
            employeeService.deleteEmployeeById(employeeIdToDel);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    response.sendRedirect("employee-manage-employees.jsp?employee_id=" + employeeId);
%>