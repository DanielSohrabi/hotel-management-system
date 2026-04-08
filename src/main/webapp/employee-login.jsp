<%@ page import="com.demo.services.EmployeeService" %>
<%@ page import="com.demo.objects.Employee" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
  List<Employee> employees = null;
  EmployeeService employeeService = new EmployeeService();
  try {
    employees = employeeService.getEmployees();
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

          <label for="employeeSelect" class="form-label">Employee</label>
          <select class="form-select mb-3" id="employeeSelect">
            <option value="" disabled selected>-- Select an Employee --</option>
            <% if (employees != null) {
              for (Employee c : employees) { %>
            <option value="<%= c.getSin() %>">
              <%= c.getFullName() %>
            </option>
            <%  }
            } %>
          </select>

          <button class="btn btn-primary w-100" onclick="goToDashboard()">
            Continue
          </button>
          <a href="../demo" class="mt-3 btn btn-primary w-100">
            Customer Login
          </a>
        </div>
      </div>
    </div>
  </div>
</div>

<script src="assets/bootstrap/js/bootstrap.min.js"></script>
<script>
  function goToDashboard() {
    const employeeId = document.getElementById("employeeSelect").value;
    if (!employeeId) {
      alert("Please select an employee.");
      return;
    }
    window.location.href = "employee-dashboard.jsp?employee_id=" + employeeId;
  }
</script>

</body>
</html>