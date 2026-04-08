<%@ page import="com.demo.services.CustomerService" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    Integer customerId = Integer.valueOf(request.getParameter("customer_id"));

    String employeeId = request.getParameter("employee_id_");

    try {
        CustomerService customerService = new CustomerService();

        customerService.deleteCustomerById(customerId);
    } catch (Exception e) {
        throw new RuntimeException(e);
    }

    response.sendRedirect("employee-manage-customers.jsp?employee_id=" + employeeId);
%>