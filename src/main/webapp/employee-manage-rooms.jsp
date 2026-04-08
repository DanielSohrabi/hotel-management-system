<%@ page import="java.util.List" %>
<%@ page import="com.demo.*" %>
<%@ page import="com.demo.services.EmployeeService" %>
<%@ page import="com.demo.services.RoomService" %>
<%@ page import="com.demo.objects.Employee" %>
<%@ page import="com.demo.objects.Room" %>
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
    int hotelNum = employee.getHotelNum();

    List<Room> rooms = null;
    RoomService roomservice = new RoomService();


    try {
        rooms = roomservice.getRoomsByHotel(hotelNum, chainId);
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
    <h1 class="mb-4">Manage rooms</h1>
    <button
            class="btn btn-primary btn-sm"
            data-bs-toggle="modal"
            data-bs-target="#createModal"
            onclick="clearCreateFormData()"
    >
        Create Room
    </button>
    <table class="table">
        <thead>
        <tr>
            <th scope="col">Room #</th>
            <th scope="col">Hotel Num</th>
            <th scope="col">Chain ID</th>
            <th scope="col">Price</th>
            <th scope="col">Capacity</th>
            <th scope="col">View Type</th>
            <th scope="col">Extendable</th>
            <th scope="col"></th>
        </tr>
        </thead>

        <tbody>
        <% if (rooms != null) {
            for (Room r : rooms) { %>
        <tr>
            <td><%= r.getRoomNum() %></td>
            <td><%= r.getHotelNum() %></td>
            <td><%= r.getChainId() %></td>
            <td><%= r.getPrice() %></td>
            <td><%= r.getCapacity() %></td>
            <td><%= r.getViewType() %></td>
            <td><%= r.getIsExtendable() %></td>

            <td>
                <button
                        class="btn btn-primary btn-sm"
                        data-bs-toggle="modal"
                        data-bs-target="#editModal"
                        onclick="setEditFormData('<%= r.getRoomNum() %>','<%= r.getHotelNum() %>','<%= r.getChainId() %>','<%= r.getPrice() %>','<%= r.getCapacity() %>','<%= r.getViewType() %>','<%= r.getIsExtendable() %>')"
                >
                    Edit
                </button>
                <form method="POST" action="employee-delete-rooms.jsp">
                    <input type="hidden" name="room_num" value="<%= r.getRoomNum() %>" />
                    <input type="hidden" name="hotel_num" value="<%= r.getHotelNum() %>" />
                    <input type="hidden" name="chain_id" value="<%= r.getChainId() %>" />
                    <input type="hidden" name="employee_id_" value="<%= employeeId %>" />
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
            <form method="POST" action="employee-edit-rooms.jsp">
                <div class="modal-body">
                    <input type="hidden" value="<%= employeeId %>" name="employee_id_" id="employee_id_form" />

                    <div class="mb-3">
                        <label class="form-label">Price</label>
                        <input type="number" class="form-control" name="price" id="price_form" />
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Capacity</label>
                        <input type="number" class="form-control" name="capacity" id="capacity_form" />
                    </div>

                    <div class="mb-3">
                        <label class="form-label">View Type</label>
                        <select class="form-control" name="view_type" id="view_type_form">
                            <option value="Sea View">Sea View</option>
                            <option value="Garden View">Garden View</option>
                        </select>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Extendable</label>
                        <select class="form-control" name="is_extendable" id="is_extendable_form">
                            <option value="true">True</option>
                            <option value="false">False</option>
                        </select>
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
            <form method="POST" action="employee-create-rooms.jsp">
                <div class="modal-body">
                    <input type="hidden" value="<%= employeeId %>" name="employee_id_" id="create_employee_id_form" />


                    <div class="mb-3">
                        <label class="form-label">Room Number</label>
                        <input type="text" class="form-control" name="room_num1" id="create_room_num_form" />
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Hotel Number</label>
                        <input type="text" class="form-control" name="hotel_num" id="create_hotel_num_form" />
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Chain ID</label>
                        <input type="text" class="form-control" name="chain_id" id="create_chain_id_form" />
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Price</label>
                        <input type="number" class="form-control" name="price" id="create_price_form" />
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Capacity</label>
                        <input type="number" class="form-control" name="capacity" id="create_capacity_form" />
                    </div>

                    <div class="mb-3">
                        <label class="form-label">View Type</label>
                        <select class="form-control" name="view_type" id="create_view_type_form">
                            <option value="Sea View">Sea View</option>
                            <option value="Garden View">Garden View</option>
                        </select>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Extendable</label>
                        <select class="form-control" name="is_extendable" id="create_is_extendable_form">
                            <option value="true">True</option>
                            <option value="false">False</option>
                        </select>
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
    function setEditFormData(roomNum, hotelNum, chainId, price, capacity, viewType, isExtendable) {
        document.getElementById("room_num_form").value = roomNum;
        document.getElementById("hotel_num_form").value = hotelNum;
        document.getElementById("chain_id_form").value = chainId;
        document.getElementById("price_form").value = price;
        document.getElementById("capacity_form").value = capacity;
        document.getElementById("view_type_form").value = viewType;
        document.getElementById("is_extendable_form").value = isExtendable.toString();
    }

    function clearCreateFormData() {
        document.getElementById("create_room_num_form").value = "";
        document.getElementById("create_hotel_num_form").value = "";
        document.getElementById("create_chain_id_form").value = "";
        document.getElementById("create_price_form").value = "";
        document.getElementById("create_capacity_form").value = "";
        document.getElementById("create_view_type_form").value = "";
        document.getElementById("create_is_extendable_form").value = "false";
    }
</script>