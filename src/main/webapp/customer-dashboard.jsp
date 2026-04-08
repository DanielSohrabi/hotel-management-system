<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.demo.services.RoomService" %>
<%@ page import="java.util.List" %>
<%@ page import="com.demo.services.HotelService" %>
<%@ page import="com.demo.services.HotelChainService" %>
<%@ page import="com.demo.objects.RoomSearchResult" %>
<%@ page import="java.sql.Date" %>

<%
  String customerId = request.getParameter("customer_id");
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

  //Submission of the form for searching
  List<RoomSearchResult> searchResults = null;
  String checkInDateStr = request.getParameter("check_in");
  String checkOutDateStr = request.getParameter("check_out");

  if (checkInDateStr != null && !checkInDateStr.isEmpty()){
    Date checkIn = Date.valueOf(checkInDateStr);
    Date checkOut = Date.valueOf(checkOutDateStr);

    String capacityStr = request.getParameter("capacity");
    Integer capacity = (capacityStr != null && !capacityStr.isEmpty()) ? Integer.valueOf(capacityStr) : null;

    String city = request.getParameter("city");

    String hotelChain = request.getParameter("hotelChain");

    String ratingStr = request.getParameter("hotelRating");
    Integer rating = (ratingStr != null && !ratingStr.isEmpty()) ? Integer.valueOf(ratingStr) : null;

    String minRoomsStr = request.getParameter("minRooms");
    Integer minRooms = (minRoomsStr != null && !minRoomsStr.isEmpty()) ? Integer.valueOf(minRoomsStr) : null;

    String maxRoomsStr = request.getParameter("maxRooms");
    Integer maxRooms = (maxRoomsStr != null && !maxRoomsStr.isEmpty()) ? Integer.valueOf(maxRoomsStr) : null;

    String minPriceStr = request.getParameter("minPrice");
    Float minPrice = (minPriceStr != null && !minPriceStr.isEmpty()) ? Float.valueOf(minPriceStr) : null;

    String maxPriceStr = request.getParameter("maxPrice");
    Float maxPrice = (maxPriceStr != null && !maxPriceStr.isEmpty()) ? Float.valueOf(maxPriceStr) : null;

    searchResults = roomService.searchAvailableRooms(checkIn, checkOut, capacity, city, hotelChain, rating, minRooms, maxRooms, minPrice, maxPrice);
  }

%>

<!DOCTYPE html>
  <html>
    <head>
      <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
      <style>
        .scrollable-pane { height: 100vh; overflow-y: auto; }
      </style>
    </head>

    <body>
      <div class="container-fluid">
        <div class="row">

          <div class="col-md-4 col-lg-3 p-4 bg-white border-end shadow-sm scrollable-pane">
            <h4 class="mb-4 text-primary fw-bold">Find a Room</h4>
            <form method="POST" action="">

              <div class="mb-3">
                <label for="checkInDate" class="form-label fw-semibold">Check-in Date *</label>
                <input type="date" class="form-control bg-light" id="checkInDate" name="check_in" required value="<%= checkInDateStr != null ? checkInDateStr : "" %>">
              </div>

              <div class="mb-3">
                <label for="checkOutDate" class="form-label fw-semibold">Check-out Date *</label>
                <input type="date" class="form-control bg-light" id="checkOutDate" name="check_out" required value="<%= checkOutDateStr != null ? checkOutDateStr : "" %>">
              </div>

              <div class="mb-3">
                <label for="roomCapacity" class="form-label fw-semibold">Room Capacity</label>
                <select class="form-select bg-light" id="roomCapacity" name="capacity">
                  <option value="" selected>Select room capacity</option>
                  <% if (roomCapacities != null) { for (Integer r : roomCapacities) { %>
                  <option value="<%= r %>"><%= r %></option>
                  <% } } %>
                </select>
              </div>

              <div class="mb-3">
                <label for="city" class="form-label fw-semibold">City</label>
                <select class="form-select bg-light" id="city" name="city">
                  <option value="" selected>Select the city</option>
                  <% if (cities != null) { for (String c : cities) { %>
                  <option value="<%= c %>"><%= c %></option>
                  <% } } %>
                </select>
              </div>

              <div class="mb-3">
                <label for="hotelChain" class="form-label fw-semibold">Hotel Chain</label>
                <select class="form-select bg-light" id="hotelChain" name="hotelChain">
                  <option value="" selected>Select the hotel chain</option>
                  <% if (names != null) { for (String n : names) { %>
                  <option value="<%= n %>"><%= n %></option>
                  <% } } %>
                </select>
              </div>

              <h6 class="mb-2 fw-semibold">Hotel Category</h6>
              <div class="mb-3 p-3 bg-light rounded border">
                <div class="form-check">
                  <input class="form-check-input" type="radio" name="hotelRating" id="anyStar" value="" checked>
                  <label class="form-check-label" for="anyStar">Any Rating</label>
                </div>
                <% for(int i=1; i<=5; i++) { %>
                <div class="form-check">
                  <input class="form-check-input" type="radio" name="hotelRating" id="star<%=i%>" value="<%=i%>">
                  <label class="form-check-label" for="star<%=i%>"><%=i%> Star</label>
                </div>
                <% } %>
              </div>

              <label class="form-label fw-semibold">Total Rooms in Hotel</label>
              <div class="row g-2 mb-3">
                <div class="col-sm-6">
                  <input type="number" class="form-control bg-light" name="minRooms" placeholder="Min" min="0">
                </div>
                <div class="col-sm-6">
                  <input type="number" class="form-control bg-light" name="maxRooms" placeholder="Max" min="0">
                </div>
              </div>

              <label class="form-label fw-semibold">Price per Night</label>
              <div class="row g-2 mb-4">
                <div class="col-sm-6">
                  <div class="input-group">
                    <span class="input-group-text bg-white">$</span>
                    <input type="number" class="form-control bg-light" name="minPrice" placeholder="Min" min="0" step="0.01">
                  </div>
                </div>
                <div class="col-sm-6">
                  <div class="input-group">
                    <span class="input-group-text bg-white">$</span>
                    <input type="number" class="form-control bg-light" name="maxPrice" placeholder="Max" min="0" step="0.01">
                  </div>
                </div>
              </div>

              <button type="submit" class="btn btn-primary w-100 fw-bold py-2 shadow-sm">Search Hotels</button>

            </form>
          </div>

          <div class="col-md-8 col-lg-9 p-4 bg-light scrollable-pane">

            <div class="d-flex justify-content-between align-items-center mb-4">
              <h2 class="fw-bold text-dark m-0">Available Rooms</h2>

              <div class="d-flex align-items-center gap-3">
                <% if (searchResults != null) { %>
                <span class="badge bg-secondary fs-6 py-2 shadow-sm"><%= searchResults.size() %> Rooms Found</span>
                <% } %>

                <a href="statistics.jsp?customer_id=<%= customerId %>" class="btn btn-dark btn-sm fw-bold shadow-sm">View System Statistics</a>
                <a href="employee-login.jsp"  class="btn btn-dark btn-sm fw-bold shadow-sm">Employee Login</a>
              </div>
            </div>

            <% if (searchResults != null && !searchResults.isEmpty()) { %>
            <div class="row row-cols-1 row-cols-xl-2 g-4">

              <% for (RoomSearchResult room : searchResults) { %>
              <div class="col">
                <div class="card h-100 shadow-sm border-0 rounded-3">
                  <div class="card-body d-flex flex-column">

                    <div class="d-flex justify-content-between align-items-start mb-1">
                      <div>
                        <h5 class="card-title fw-bold mb-0 text-dark"><%= room.getHotelName() %></h5>
                        <small class="text-muted fw-semibold text-uppercase" style="letter-spacing: 0.5px;"><%= room.getHotelChainName() %></small>
                      </div>
                      <div class="text-end">
                        <span class="badge bg-success fs-6 py-2 px-3 shadow-sm">$<%= String.format("%.2f", room.getPrice()) %></span>
                        <div class="text-muted small mt-1">per night</div>
                      </div>
                    </div>

                    <div class="mb-3 text-warning">
                      <span><%=room.getRating()%> ★</span>
                    </div>

                    <div class="bg-light p-3 rounded mb-3">
                      <p class="card-text mb-2 small">
                        <strong>Address:</strong> <%= room.getAddress() %>
                      </p>
                      <p class="card-text mb-0 small">
                        <strong> Room <%= room.getRoomNum() %>:</strong> Sleeps <%= room.getCapacity() %> people
                      </p>
                    </div>

                    <form action="booking-confirmation.jsp" method="POST" class="mt-auto">
                      <input type="hidden" name="chainId" value="<%= room.getChainId() %>">
                      <input type="hidden" name="hotelNum" value="<%= room.getHotelNum() %>">
                      <input type="hidden" name="customerId" value="<%= customerId %>">
                      <input type="hidden" name="roomNum" value="<%= room.getRoomNum()%>">
                      <input type="hidden" name="hotelName" value="<%= room.getHotelName() %>">
                      <input type="hidden" name="price" value="<%= room.getPrice() %>">
                      <input type="hidden" name="startDate" value="<%= checkInDateStr %>">
                      <input type="hidden" name="endDate" value="<%= checkOutDateStr %>">
                      <button type="submit" class="btn btn-outline-primary w-100 fw-bold">Book This Room</button>
                    </form>

                  </div>
                </div>
              </div>
              <% } %>

            </div>

            <% } else if (searchResults != null) { %>
            <div class="alert alert-warning shadow-sm border-0" role="alert">
              No rooms found. Please try adjusting your filters on the left.
            </div>
            <% } else { %>
            <div class="alert alert-info shadow-sm border-0 bg-white" role="alert">
              Please enter your Check-in and Check-out dates on the left and click "Search Hotels" to view available rooms.
            </div>
            <% } %>

          </div>
        </div>
      </div>

      <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>
  </html>