<%@ page import="com.demo.services.CustomerService" %>
<%@ page import="com.demo.objects.Customer" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    List<Customer> customers = null;
    CustomerService customerService = new CustomerService();
    try {
        customers = customerService.getCustomers();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>e-Hotels Login</title>
    <link rel="stylesheet" href="assets/bootstrap/css/bootstrap.min.css">
</head>
<body>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-4">
            <div class="card">
                <div class="card-body">
                    <h4 class="card-title text-center mb-4">e-Hotels Login</h4>

                    <label for="customerSelect" class="form-label">Select Customer</label>
                    <select class="form-select mb-3" id="customerSelect">
                        <option value="" disabled selected>-- Select a customer --</option>
                        <% if (customers != null) {
                            for (Customer c : customers) { %>
                        <option value="<%= c.getCustomerId() %>">
                            <%= c.getFullName() %>
                        </option>
                        <%  }
                        } %>
                    </select>

                    <button class="btn btn-primary w-100" onclick="goToDashboard()">
                        Continue
                    </button>

                    <a href="employee-login.jsp" class="mt-3 btn btn-primary w-100">
                        Employee Login
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="assets/bootstrap/js/bootstrap.min.js"></script>
<script>
    function goToDashboard() {
        const customerId = document.getElementById("customerSelect").value;
        if (!customerId) {
            alert("Please select a customer.");
            return;
        }
        window.location.href = "customer-dashboard.jsp?customer_id=" + customerId;
    }
</script>

</body>
</html>