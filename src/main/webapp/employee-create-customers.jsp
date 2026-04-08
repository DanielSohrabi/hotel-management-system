<%@ page import="com.demo.services.CustomerService" %>
<%@ page import="com.demo.objects.Customer" %>
<%@ page import="java.sql.Date" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%

    String firstName = request.getParameter("first_name");
    String middleName = request.getParameter("middle_name");
    String lastName = request.getParameter("last_name");
    String idType = request.getParameter("id_type");
    String idNum = request.getParameter("id_num");
    String streetNumber = request.getParameter("address_street_number");
    String streetName = request.getParameter("address_street_name");
    String aptNumber = request.getParameter("address_street_apt_number");
    String city = request.getParameter("address_city");
    String province = request.getParameter("address_province");
    String postalCode = request.getParameter("address_postal_code");
    String employeeId = request.getParameter("employee_id_");

    Date dateOfRegistration = new Date(System.currentTimeMillis());

    try {
        CustomerService customerService = new CustomerService();

        // should we be setting id 0 ?????
        Customer customer = new Customer(0, idType, idNum, firstName, middleName, lastName, streetNumber, streetName, aptNumber, city, province, postalCode, dateOfRegistration);

        customerService.createCustomer(customer);
    } catch (Exception e) {
        throw new RuntimeException(e);
    }

    response.sendRedirect("employee-manage-customers.jsp?employee_id=" + employeeId);
%>