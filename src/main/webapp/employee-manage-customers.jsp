<%@ page import="com.demo.services.CustomerService" %>
<%@ page import="com.demo.objects.Customer" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Customers</title>
    <link rel="stylesheet" href="assets/bootstrap/css/bootstrap.min.css">
</head>

<%
    String employeeId = request.getParameter("employee_id");

    List<Customer> customers = null;
    CustomerService customerService = new CustomerService();
    try {
        customers = customerService.getCustomers();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand text-white" href="employee-dashboard.jsp?employee_id=<%= employeeId %>">Employee Dashboard</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarText">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarText">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">

                <li class="nav-item">
                    <a class="nav-link active text-white" href="employee-manage-customers.jsp?employee_id=<%= employeeId %>">Manage Customers</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link active text-white" href="employee-manage-employees.jsp?employee_id=<%= employeeId %>">Manage Employees</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link active text-white" href="employee-manage-hotels.jsp?employee_id=<%= employeeId %>">Manage Hotels</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link active text-white" href="employee-manage-rooms.jsp?employee_id=<%= employeeId %>">Manage Rooms</a>
                </li>

            </ul>

        </div>
    </div>
</nav>

<div class="container mt-4">
    <h1 class="mb-4">Manage Customers</h1>
    <button
            class="btn btn-primary btn-sm"
            data-bs-toggle="modal"
            data-bs-target="#createModal"
            onclick="clearCreateFormData()"
    >
        Create Customer
    </button>
    <table class="table">
        <thead>
            <tr>
                <th scope="col">#</th>
                <th scope="col">First</th>
                <th scope="col">Middle</th>
                <th scope="col">Last</th>
                <th scope="col">ID Type</th>
                <th scope="col">ID Number</th>
                <th scope="col">Street</th>
                <th scope="col">Apt</th>
                <th scope="col">City</th>
                <th scope="col">Province</th>
                <th scope="col">Postal Code</th>
                <th scope="col">Registered</th>
                <th scope="col"></th>
            </tr>
        </thead>

        <tbody>
            <% if (customers != null) {
                for (Customer c : customers) { %>
        <tr>
            <td><%= c.getCustomerId() %></td>
            <td><%= c.getFirstName() %></td>
            <td><%= c.getMiddleName() %></td>
            <td><%= c.getLastName() %></td>
            <td><%= c.getIdType() %></td>
            <td><%= c.getIdNum() %></td>
            <td><%= c.getAddressStreetNumber() %> <%= c.getAddressStreetName() %></td>
            <td><%= c.getAddressStreetAptNumber() %></td>
            <td><%= c.getAddressCity() %></td>
            <td><%= c.getAddressProvince() %></td>
            <td><%= c.getAddressPostalCode() %></td>
            <td><%= c.getDateOfRegistration() %></td>
            <td>
                <button
                        class="btn btn-primary btn-sm"
                        data-bs-toggle="modal"
                        data-bs-target="#editModal"
                        onclick="setEditFormData(<%= c.getCustomerId() %>, '<%= c.getFirstName() %>', '<%= c.getMiddleName() %>', '<%= c.getLastName() %>', '<%= c.getIdType() %>', '<%= c.getIdNum() %>', '<%= c.getAddressStreetNumber() %>', '<%= c.getAddressStreetName() %>', '<%= c.getAddressStreetAptNumber() %>', '<%= c.getAddressCity() %>', '<%= c.getAddressProvince() %>', '<%= c.getAddressPostalCode() %>')"
                >
                    Edit
                </button>
                <form method="POST" action="employee-delete-customers.jsp">
                    <input type="hidden" value="<%= c.getCustomerId() %>" name="customer_id" />
                    <input type="hidden" value="<%= employeeId %>" name="employee_id_" />
                    <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                </form>
            </td>
        </tr>
        <% } } %>
        </tbody>
    </table>
</div>

<div class="modal fade" id="editModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Edit Customer</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form method="POST" action="employee-edit-customers.jsp">
                <div class="modal-body">
                    <input type="hidden" value="<%= employeeId %>" name="employee_id_" id="employee_id_form" />

                    <input type="hidden" name="customer_id" id="customer_id_form" />
                    <div class="mb-3">
                        <label class="form-label">First Name</label>
                        <input type="text" class="form-control" name="first_name" id="first_name_form" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Middle Name</label>
                        <input type="text" class="form-control" name="middle_name" id="middle_name_form" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Last Name</label>
                        <input type="text" class="form-control" name="last_name" id="last_name_form" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label">ID Type</label>
                        <select class="form-control" name="id_type" id="id_type_form">
                            <option value="Passport">Passport</option>
                            <option value="Drivers License">Drivers License</option>
                            <option value="SIN">SIN</option>
                            <option value="SSN">SSN</option>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">ID Number</label>
                        <input type="text" class="form-control" name="id_num" id="id_num_form" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Street Number</label>
                        <input type="text" class="form-control" name="address_street_number" id="address_street_number_form" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Street Name</label>
                        <input type="text" class="form-control" name="address_street_name" id="address_street_name_form" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Apt Number</label>
                        <input type="text" class="form-control" name="address_street_apt_number" id="address_street_apt_number_form" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label">City</label>
                        <input type="text" class="form-control" name="address_city" id="address_city_form" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Province</label>
                        <input type="text" class="form-control" name="address_province" id="address_province_form" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Postal Code</label>
                        <input type="text" class="form-control" name="address_postal_code" id="address_postal_code_form" />
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary">Save</button>
                </div>
            </form>
        </div>
    </div>
</div>

<div class="modal fade" id="createModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Create Customer</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form method="POST" action="employee-create-customers.jsp">
                <input type="hidden" value="<%= employeeId %>" name="employee_id_" id="create_employee_id_form" />

                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">First Name</label>
                        <input type="text" class="form-control" name="first_name" id="create_first_name_form" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Middle Name</label>
                        <input type="text" class="form-control" name="middle_name" id="create_middle_name_form" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Last Name</label>
                        <input type="text" class="form-control" name="last_name" id="create_last_name_form" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label">ID Type</label>
                        <select class="form-control" name="id_type" id="create_id_type_form">
                            <option value="Passport">Passport</option>
                            <option value="Drivers License">Drivers License</option>
                            <option value="SIN">SIN</option>
                            <option value="SSN">SSN</option>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">ID Number</label>
                        <input type="text" class="form-control" name="id_num" id="create_id_num_form" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Street Number</label>
                        <input type="text" class="form-control" name="address_street_number" id="create_address_street_number_form" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Street Name</label>
                        <input type="text" class="form-control" name="address_street_name" id="create_address_street_name_form" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Apt Number</label>
                        <input type="text" class="form-control" name="address_street_apt_number" id="create_address_street_apt_number_form" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label">City</label>
                        <input type="text" class="form-control" name="address_city" id="create_address_city_form" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Province</label>
                        <input type="text" class="form-control" name="address_province" id="create_address_province_form" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Postal Code</label>
                        <input type="text" class="form-control" name="address_postal_code" id="create_address_postal_code_form" />
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary">Save</button>
                </div>
            </form>
        </div>
    </div>
</div>
</body>
</html>

<script src="assets/bootstrap/js/bootstrap.min.js"></script>
<script>
    function setEditFormData(id, firstName, middleName, lastName, idType, idNum,
                             streetNumber, streetName, aptNumber, city, province, postalCode) {
        document.getElementById("customer_id_form").value = id;
        document.getElementById("first_name_form").value = firstName;
        document.getElementById("middle_name_form").value = middleName;
        document.getElementById("last_name_form").value = lastName;
        document.getElementById("id_type_form").value = idType;
        document.getElementById("id_num_form").value = idNum;
        document.getElementById("address_street_number_form").value = streetNumber;
        document.getElementById("address_street_name_form").value = streetName;
        document.getElementById("address_street_apt_number_form").value = aptNumber;
        document.getElementById("address_city_form").value = city;
        document.getElementById("address_province_form").value = province;
        document.getElementById("address_postal_code_form").value = postalCode;
    }
    function clearCreateFormData() {
        document.getElementById("create_customer_id_form").value = "";
        document.getElementById("create_first_name_form").value = "";
        document.getElementById("create_middle_name_form").value = "";
        document.getElementById("create_last_name_form").value = "";
        document.getElementById("create_id_type_form").value = "";
        document.getElementById("create_id_num_form").value = "";
        document.getElementById("create_address_street_number_form").value = "";
        document.getElementById("create_address_street_name_form").value = "";
        document.getElementById("create_address_street_apt_number_form").value = "";
        document.getElementById("create_address_city_form").value = "";
        document.getElementById("create_address_province_form").value = "";
        document.getElementById("create_address_postal_code_form").value = "";
    }
</script>