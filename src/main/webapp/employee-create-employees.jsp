<%@ page import="com.demo.services.EmployeeService" %>
<%@ page import="com.demo.objects.Employee" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String sin = request.getParameter("sin");
    String firstName = request.getParameter("first_name");
    String middleName = request.getParameter("middle_name");
    String lastName = request.getParameter("last_name");
    String streetNumber = request.getParameter("address_street_number");
    String streetName = request.getParameter("address_street_name");
    String aptNumber = request.getParameter("address_street_apt_number");
    String city = request.getParameter("address_city");
    String province = request.getParameter("address_province");
    String postalCode = request.getParameter("address_postal_code");
    int hotelNum = Integer.parseInt(request.getParameter("hotel_num"));
    int chainId = Integer.parseInt(request.getParameter("chain_id"));

    String employeeId = request.getParameter("employee_id");

    try {
        EmployeeService employeeService = new EmployeeService();
        Employee employee = new Employee(sin, firstName, middleName, lastName,
                streetNumber, streetName, aptNumber,
                city, province, postalCode,
                hotelNum, chainId);
        employeeService.createEmployee(employee);
    } catch (Exception e) {
        throw new RuntimeException(e);
    }

    response.sendRedirect("employee-manage-employees.jsp?employee_id=" + employeeId);
%>