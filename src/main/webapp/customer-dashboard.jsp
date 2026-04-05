<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.demo.RoomService" %>
<%@ page import="java.util.List" %>

<%
  List<Integer> roomCapacities = null;
  RoomService roomService = new RoomService();
  try {
    roomCapacities = roomService.getRoomCapacities();
  } catch (Exception e) {
    e.printStackTrace();
  }
%>

<!DOCTYPE html>

  <html>
    <head>
      <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>


    <body>
      <div class="container-fluid">
        <form>

          <div class="mb-3">
            <label for="checkInDate" class="form-label">Check-in Date</label>
            <input type="date" class="form-control" id="checkInDate" name="check_in">
          </div>

          <div class="mb-3">
            <label for="checkOutDate" class="form-label">Check-out Date</label>
            <input type="date" class="form-control" id="checkOutDate" name="check_out">
          </div>

          <label for="roomCapacity" class="form-label">Room Capacity</label>
          <select class="form-select" id="roomCapacity" name="capacity">
            <option selected>Select room capacity</option>
            <% if (roomCapacities != null) {
              for (Integer r : roomCapacities) { %>
            <option value="<%= r %>">
              <%= r %>
            </option>
            <%  }
            } %>
          </select>

          <label for="city" class="form-label">City</label>
          <select class="form-select" id="city">
            <option selected>Select the city</option>
            <option value="ottawa">Ottawa</option>
            <option value="2">s</option>
            <option value="3">3</option>
          </select>

          <label for="hotelChain" class="form-label">City</label>
          <select class="form-select" id="hotelChain">
            <option selected>Select the hotel chain</option>
            <option value="ottawa">Ottawa</option>
            <option value="2">s</option>
            <option value="3">3</option>
          </select>

          <h6 class="mb-3">Select Hotel Category:</h6>

          <div class="form-check">
            <input class="form-check-input" type="radio" name="hotelRating" id="oneStar" value="1" checked>
            <label class="form-check-label" for="year1">1 star</label>
          </div>

          <div class="form-check">
            <input class="form-check-input" type="radio" name="hotelRating" id="twoStar" value="2">
            <label class="form-check-label" for="twoStar">2 star</label>
          </div>

          <div class="form-check">
            <input class="form-check-input" type="radio" name="hotelRating" id="threeStar" value="3">
            <label class="form-check-label" for="threeStar">3 star</label>
          </div>

          <div class="form-check">
            <input class="form-check-input" type="radio" name="hotelRating" id="fourStar" value="4">
            <label class="form-check-label" for="fourStar">4 star</label>
          </div>

          <div class="form-check">
            <input class="form-check-input" type="radio" name="hotelRating" id="fiveStar" value="5">
            <label class="form-check-label" for="fiveStar">5 star</label>
          </div>

          <label for="numRooms" class="form-label">Number of rooms in the hotel</label>
          <select class="form-select" id="numRooms">
            <option selected>Select</option>
            <option value="ottawa">Ottawa</option>
            <option value="2">s</option>
            <option value="3">3</option>
          </select>


        </form>
      </div>

      <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>




  </html>