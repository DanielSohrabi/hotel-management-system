<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.demo.RoomService" %>
<%@ page import="java.util.List" %>
<%@ page import="com.demo.HotelService" %>
<%@ page import="com.demo.HotelChainService" %>

<%
  List<Integer> roomCapacities = null;
  RoomService roomService = new RoomService();
  try {
    roomCapacities = roomService.getRoomCapacities();
  } catch (Exception e) {
    e.printStackTrace();
  }

  List<String> cities = null;
  HotelService hotelService = new HotelService();
  try{
    cities = hotelService.getCities();
  } catch (Exception e){}

  List<String> names = null;
  HotelChainService hotelChainService = new HotelChainService();
  try{
    names = hotelChainService.getHotelChainNames();
  } catch (Exception e){}
%>

<!DOCTYPE html>

  <html>
    <head>
      <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>


    <body>
      <div class="container-fluid">
        <div class="row vh-100 align-items-center ">
          <div class="col-3 p-4" style="background: lightpink">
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
                <% if (cities != null) {
                  for (String c : cities) { %>
                <option value="<%= c %>">
                  <%= c %>
                </option>
                <%  }
                } %>
              </select>

              <label for="hotelChain" class="form-label">Hotel Chain</label>
              <select class="form-select" id="hotelChain">
                <option selected>Select the hotel chain</option>
                <% if (names != null) {
                  for (String n : names) { %>
                <option value="<%= n %>">
                  <%= n %>
                </option>
                <%  }
                } %>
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

              <label class="form-label">Number of rooms in the hotel</label>
              <div class="row g-2">
                <div class="col-sm-6">
                  <input type="number" class="form-control" id="minRooms" name="minRooms" placeholder="Min" min="0">
                </div>
                <div class="col-sm-6">
                  <input type="number" class="form-control" id="maxRooms" name="maxRooms" placeholder="Max" min="0">
                </div>
              </div>


              <label class="form-label">Price per Night</label>
              <div class="row g-2">
                <div class="col-sm-6">
                  <div class="input-group">
                    <span class="input-group-text">$</span>
                    <input type="number" class="form-control" name="minPrice" placeholder="Min" min="0" step="0.01">
                  </div>
                </div>
                <div class="col-sm-6">
                  <div class="input-group">
                    <span class="input-group-text">$</span>
                    <input type="number" class="form-control" name="maxPrice" placeholder="Max" min="0" step="0.01">
                  </div>
                </div>
              </div>

            </form>
            <div class="mt-4">
              <button type="submit" class="btn btn-primary w-100">Search Hotels</button>
            </div>

          </div>
          <div class="col-9" style="background: #0c63e4">
            <h1>RESULTS</h1>
          </div>
        </div>
      </div>

      <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>




  </html>