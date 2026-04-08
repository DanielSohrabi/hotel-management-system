<%@ page import="com.demo.services.HotelService" %>
<%@ page import="com.demo.objects.Employee" %>
<%@ page import="java.util.List" %>
<%@ page import="com.demo.services.EmployeeService" %>
<%@ page import="com.demo.objects.Hotel" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage hotels</title>
    <link rel="stylesheet" href="assets/bootstrap/css/bootstrap.min.css">
</head>

<%
    String employeeId = request.getParameter("employee_id");
    EmployeeService employeeService = new EmployeeService();
    Employee employee = null;
    try {
        employee = employeeService.getEmployeeById(employeeId);
    } catch (Exception e) {
        throw new RuntimeException(e);
    }

    int chainId = employee.getChainId();

    List<Hotel> hotels = null;
    HotelService hotelservice = new HotelService();
    try {
        hotels = hotelservice.getHotelsByChain(chainId);
        System.out.println(hotels);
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
    <h1 class="mb-4">Manage hotels</h1>
    <button
            class="btn btn-primary btn-sm"
            data-bs-toggle="modal"
            data-bs-target="#createModal"
            onclick="clearCreateFormData()"
    >
        Create Hotel
    </button>
    <table class="table">
        <thead>
        <tr>
            <th scope="col">Hotel Num</th>
            <th scope="col">Chain ID</th>
            <th scope="col">Name</th>
            <th scope="col">Rating</th>
            <th scope="col">Manager SIN</th>
            <th scope="col">Email</th>
            <th scope="col">Street</th>
            <th scope="col">Apt</th>
            <th scope="col">City</th>
            <th scope="col">Province</th>
            <th scope="col">Postal Code</th>
            <th scope="col"></th>
        </tr>
        </thead>

        <tbody>
        <% if (hotels != null) {
            for (Hotel h : hotels) { %>
        <tr>
            <td><%= h.getHotelNum() %></td>
            <td><%= h.getChainId() %></td>
            <td><%= h.getName() %></td>
            <td><%= h.getRating() %></td>
            <td><%= h.getManagerSin() %></td>
            <td><%= h.getContactEmail() %></td>
            <td><%= h.getAddressStreetNumber() %> <%= h.getAddressStreetName() %></td>
            <td><%= h.getAddressStreetAptNumber() %></td>
            <td><%= h.getAddressCity() %></td>
            <td><%= h.getAddressProvince() %></td>
            <td><%= h.getAddressPostalCode() %></td>

            <td>
                <button
                        class="btn btn-primary btn-sm"
                        data-bs-toggle="modal"
                        data-bs-target="#editModal"
                        onclick="setEditFormData('<%= h.getHotelNum() %>','<%= h.getChainId() %>','<%= h.getName() %>','<%= h.getRating() %>','<%= h.getManagerSin() %>','<%= h.getContactEmail() %>','<%= h.getAddressStreetNumber() %>','<%= h.getAddressStreetName() %>','<%= h.getAddressStreetAptNumber() %>','<%= h.getAddressCity() %>','<%= h.getAddressProvince() %>','<%= h.getAddressPostalCode() %>')"
                >
                    Edit
                </button>
                <form method="POST" action="employee-delete-hotels.jsp">
                    <input type="hidden" name="employee_id_" value="<%= employeeId %>" />
                    <input type="hidden" value="<%= h.getHotelNum() %>" name="hotel_num" />
                    <input type="hidden" value="<%= h.getChainId() %>" name="chain_id" />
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
                <h5 class="modal-title">Edit Hotel</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form method="POST" action="employee-edit-hotels.jsp">
                <div class="modal-body">
                    <input type="hidden" value="<%= employeeId %>" name="employee_id_" id="employee_id_form" />
                    <input type="hidden" name="hotel_num" id="hotel_num_form" />
                    <input type="hidden" name="chain_id" id="chain_id_form" />

                    <div class="mb-3">
                        <label class="form-label">Name</label>
                        <input type="text" class="form-control" name="name" id="name_form" />
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Rating</label>
                        <input type="number" class="form-control" name="rating" id="rating_form" />
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Manager SIN</label>
                        <input type="text" class="form-control" name="manager_sin" id="manager_sin_form" />
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Contact Email</label>
                        <input type="text" class="form-control" name="contact_email" id="contact_email_form" />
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
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        <button type="submit" class="btn btn-primary">Save</button>
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>

<div class="modal fade" id="createModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Create Hotel</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form method="POST" action="employee-create-hotels.jsp">
                <div class="modal-body">
                    <input type="hidden" value="<%= employeeId %>" name="employee_id_" id="create_employee_id_form" />

                    <div class="mb-3">
                        <label class="form-label">Hotel Number</label>
                        <input type="text" class="form-control" name="hotel_num" id="create_hotel_num_form" />
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Chain ID</label>
                        <input type="text" class="form-control" name="chain_id" id="create_chain_id_form" />
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Name</label>
                        <input type="text" class="form-control" name="name" id="create_name_form" />
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Rating</label>
                        <input type="number" class="form-control" name="rating" id="create_rating_form" />
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Manager SIN</label>
                        <input type="text" class="form-control" name="manager_sin" id="create_manager_sin_form" />
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Contact Email</label>
                        <input type="text" class="form-control" name="contact_email" id="create_contact_email_form" />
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
    function setEditFormData(hotelNum, chainId, name, rating, managerSin,
                             contactEmail, streetNumber, streetName, aptNumber, city, province, postalCode) {
        document.getElementById("hotel_num_form").value = hotelNum;
        document.getElementById("chain_id_form").value = chainId;
        document.getElementById("name_form").value = name;
        document.getElementById("rating_form").value = rating;
        document.getElementById("manager_sin_form").value = managerSin;
        document.getElementById("contact_email_form").value = contactEmail;
        document.getElementById("address_street_number_form").value = streetNumber;
        document.getElementById("address_street_name_form").value = streetName;
        document.getElementById("address_street_apt_number_form").value = aptNumber;
        document.getElementById("address_city_form").value = city;
        document.getElementById("address_province_form").value = province;
        document.getElementById("address_postal_code_form").value = postalCode;
    }
    function clearCreateFormData() {
        document.getElementById("create_hotel_num_form").value = "";
        document.getElementById("create_chain_id_form").value = "";
        document.getElementById("create_name_form").value = "";
        document.getElementById("create_rating_form").value = "";
        document.getElementById("create_manager_sin_form").value = "";
        document.getElementById("create_contact_email_form").value = "";
        document.getElementById("create_address_street_number_form").value = "";
        document.getElementById("create_address_street_name_form").value = "";
        document.getElementById("create_address_street_apt_number_form").value = "";
        document.getElementById("create_address_city_form").value = "";
        document.getElementById("create_address_province_form").value = "";
        document.getElementById("create_address_postal_code_form").value = "";
    }
</script>