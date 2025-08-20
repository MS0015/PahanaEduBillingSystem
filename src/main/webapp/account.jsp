<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Account Details - Pahana Edu Bookshop</title>
    <script>
        var customers = [];
        
        function loadData() {
            <%
                // Load all customers for autocomplete
                List allCustomers = (List) request.getAttribute("allCustomers");
                if (allCustomers == null) {
                    // If not already loaded, we'll load them via servlet
            %>
            customers = [];
            <%
                } else {
                    for (int i = 0; i < allCustomers.size(); i++) {
                        Object customerObj = allCustomers.get(i);
                        try {
                            String accountNo = (String) customerObj.getClass().getMethod("getAccountNo").invoke(customerObj);
                            String name = (String) customerObj.getClass().getMethod("getName").invoke(customerObj);
            %>
            customers.push({id: '<%= accountNo %>', name: '<%= accountNo %> - <%= name %>'});
            <%
                        } catch (Exception e) {}
                    }
                }
            %>
        }
        
        function showCustomers(input) {
            var list = document.getElementById('customerList');
            var value = input.value.toLowerCase();
            list.innerHTML = '';
            
            if (value.length > 0 && customers.length > 0) {
                var count = 0;
                for (var i = 0; i < customers.length && count < 10; i++) {
                    if (customers[i].name.toLowerCase().indexOf(value) > -1 || customers[i].id.toLowerCase().indexOf(value) > -1) {
                        var div = document.createElement('div');
                        div.innerHTML = customers[i].name;
                        div.onclick = function() {
                            input.value = this.innerHTML.split(' - ')[0];
                            list.style.display = 'none';
                        };
                        div.onmouseover = function() {
                            this.style.backgroundColor = '#e8f4f8';
                        };
                        div.onmouseout = function() {
                            this.style.backgroundColor = 'white';
                        };
                        div.style.padding = '10px';
                        div.style.cursor = 'pointer';
                        div.style.borderBottom = '1px solid #ddd';
                        div.style.backgroundColor = 'white';
                        list.appendChild(div);
                        count++;
                    }
                }
                if (count > 0) {
                    list.style.display = 'block';
                } else {
                    list.style.display = 'none';
                }
            } else {
                list.style.display = 'none';
            }
        }
        
        function searchAccount() {
            var accountNo = document.getElementById('searchInput').value;
            if (accountNo.trim() === '') {
                alert('Please enter account number');
                return;
            }
            if (accountNo.indexOf(' - ') > -1) {
                accountNo = accountNo.split(' - ')[0];
            }
            window.location.href = 'account?action=search&accountNo=' + accountNo;
        }
        
        function clearSearch() {
            document.getElementById('searchInput').value = '';
            document.getElementById('customerList').style.display = 'none';
            window.location.href = 'account';
        }
        
        function hideList() {
            document.getElementById('customerList').style.display = 'none';
        }
        
        function testData() {
            console.log('Customers loaded:', customers.length);
            if (customers.length > 0) {
                console.log('First customer:', customers[0]);
            }
        }
        
        window.onload = function() {
            loadData();
            testData();
        };
        document.onclick = hideList;
    </script>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f5f5f5; margin: 0; padding: 0;">
    <div style="background-color: #2c3e50; color: white; padding: 20px; text-align: center; margin-bottom: 0px;">
        <h1>Pahana Edu Bookshop</h1>
        <h2>Account Details</h2>
    </div>
    
    <div style="text-align: center; padding: 12px; background-color: #34495e; margin-bottom: 20px;">
        <a href="home.jsp" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Home</a>
        <a href="customers" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Customer Management</a>
        <a href="items" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Item Management</a>
        <a href="account" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px; background-color: #2c3e50; border-radius: 3px;">Account Details</a>
        <a href="billing" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Billing</a>
        <a href="help.jsp" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Help</a>
        <a href="login.jsp" style="color: #e74c3c; text-decoration: none; margin: 0 15px; padding: 8px 12px; border: 1px solid #e74c3c; border-radius: 3px;">Logout</a>
    </div>
    
    <div style="max-width: 800px; margin: 0 auto; background-color: white; padding: 20px; border: 1px solid #ccc;">

        <%
            String error = request.getParameter("error");
            if ("not_found".equals(error)) {
        %>
            <div style="background-color: #ffcccc; padding: 10px; margin: 10px 0; border: 1px solid #ff0000; color: #cc0000;">Customer account not found!</div>
        <%
            } else if ("invalid_account".equals(error)) {
        %>
            <div style="background-color: #ffcccc; padding: 10px; margin: 10px 0; border: 1px solid #ff0000; color: #cc0000;">Please enter a valid account number!</div>
        <%
            }
        %>

        <div style="background-color: #ecf0f1; padding: 15px; margin: 10px 0; border: 1px solid #ccc;">
            <h3>Search Customer Account</h3>
            <table style="width: 100%;">
                <tr>
                    <td style="width: 150px;">Account Number:</td>
                    <td>
                        <div style="position: relative; display: inline-block;">
                            <input type="text" id="searchInput" placeholder="Type account number or customer name..." value="<%= request.getParameter("accountNo") != null ? request.getParameter("accountNo") : "" %>" onkeyup="showCustomers(this)" onclick="event.stopPropagation()" style="width: 300px; padding: 8px; border: 1px solid #ccc;">
                            <div id="customerList" style="display: none; position: absolute; top: 35px; left: 0; width: 300px; background: white; border: 1px solid #333; box-shadow: 0 2px 5px rgba(0,0,0,0.3); max-height: 150px; overflow-y: auto; z-index: 1000;"></div>
                        </div>
                        <br><br>
                        <button type="button" onclick="searchAccount()" style="background-color: #3498db; color: white; padding: 8px 15px; border: none; margin: 0 5px;">Search</button>
                        <button type="button" onclick="clearSearch()" style="background-color: #95a5a6; color: white; padding: 8px 15px; border: none; margin: 0 5px;">Clear</button>
                    </td>
                </tr>
            </table>
        </div>

        <%
            Object customer = request.getAttribute("customer");
            if (customer != null) {
                try {
                    String accountNo = (String) customer.getClass().getMethod("getAccountNo").invoke(customer);
                    String name = (String) customer.getClass().getMethod("getName").invoke(customer);
                    String phone = (String) customer.getClass().getMethod("getPhone").invoke(customer);
                    String email = (String) customer.getClass().getMethod("getEmail").invoke(customer);
                    String address = (String) customer.getClass().getMethod("getAddress").invoke(customer);
                    String createdDate = (String) customer.getClass().getMethod("getCreatedDate").invoke(customer);
                    
                    if (email == null) email = "Not provided";
                    if (address == null) address = "Not provided";
                    if (phone == null) phone = "Not provided";
        %>
        
        <div style="background-color: #ecf0f1; padding: 15px; margin: 10px 0; border: 1px solid #ccc;">
            <h3>Customer Information</h3>
            <table style="width: 100%; border-collapse: collapse;">
                <tr>
                    <td style="padding: 10px; border: 1px solid #ccc; background-color: #34495e; color: white; font-weight: bold; width: 30%;">Account Number:</td>
                    <td style="padding: 10px; border: 1px solid #ccc;"><%= accountNo %></td>
                </tr>
                <tr>
                    <td style="padding: 10px; border: 1px solid #ccc; background-color: #34495e; color: white; font-weight: bold;">Customer Name:</td>
                    <td style="padding: 10px; border: 1px solid #ccc;"><%= name %></td>
                </tr>
                <tr>
                    <td style="padding: 10px; border: 1px solid #ccc; background-color: #34495e; color: white; font-weight: bold;">Phone Number:</td>
                    <td style="padding: 10px; border: 1px solid #ccc;"><%= phone %></td>
                </tr>
                <tr>
                    <td style="padding: 10px; border: 1px solid #ccc; background-color: #34495e; color: white; font-weight: bold;">Email Address:</td>
                    <td style="padding: 10px; border: 1px solid #ccc;"><%= email %></td>
                </tr>
                <tr>
                    <td style="padding: 10px; border: 1px solid #ccc; background-color: #34495e; color: white; font-weight: bold;">Address:</td>
                    <td style="padding: 10px; border: 1px solid #ccc;"><%= address %></td>
                </tr>
                <tr>
                    <td style="padding: 10px; border: 1px solid #ccc; background-color: #34495e; color: white; font-weight: bold;">Account Created:</td>
                    <td style="padding: 10px; border: 1px solid #ccc;"><%= createdDate %></td>
                </tr>
            </table>
        </div>

        <%
                    List bills = (List) request.getAttribute("bills");
                    if (bills != null && bills.size() > 0) {
        %>
        <div style="background-color: #ecf0f1; padding: 15px; margin: 10px 0; border: 1px solid #ccc;">
            <h3>Recent Bills</h3>
            <table style="width: 100%; border-collapse: collapse;">
                <tr style="background-color: #34495e; color: white;">
                    <th style="border: 1px solid #ccc; padding: 8px;">Bill ID</th>
                    <th style="border: 1px solid #ccc; padding: 8px;">Date</th>
                    <th style="border: 1px solid #ccc; padding: 8px;">Total Amount</th>
                    <th style="border: 1px solid #ccc; padding: 8px;">Discount</th>
                    <th style="border: 1px solid #ccc; padding: 8px;">Final Amount</th>
                    <th style="border: 1px solid #ccc; padding: 8px;">Actions</th>
                </tr>
                <%
                    for (int i = 0; i < bills.size(); i++) {
                        Object billObj = bills.get(i);
                        try {
                            Integer billId = (Integer) billObj.getClass().getMethod("getBillId").invoke(billObj);
                            String billDate = (String) billObj.getClass().getMethod("getBillDate").invoke(billObj);
                            Double totalAmount = (Double) billObj.getClass().getMethod("getTotalAmount").invoke(billObj);
                            Double discountAmount = (Double) billObj.getClass().getMethod("getDiscountAmount").invoke(billObj);
                            Double finalAmount = (Double) billObj.getClass().getMethod("getFinalAmount").invoke(billObj);
                %>
                <tr style="background-color: <%= i % 2 == 0 ? "#f8f9fa" : "white" %>;">
                    <td style="border: 1px solid #ccc; padding: 8px; text-align: center;"><%= billId %></td>
                    <td style="border: 1px solid #ccc; padding: 8px;"><%= billDate %></td>
                    <td style="border: 1px solid #ccc; padding: 8px; text-align: right;">Rs. <%= String.format("%.2f", totalAmount) %></td>
                    <td style="border: 1px solid #ccc; padding: 8px; text-align: right;">Rs. <%= String.format("%.2f", discountAmount) %></td>
                    <td style="border: 1px solid #ccc; padding: 8px; text-align: right; font-weight: bold;">Rs. <%= String.format("%.2f", finalAmount) %></td>
                    <td style="border: 1px solid #ccc; padding: 8px; text-align: center;">
                        <a href="billing?action=viewBill&billId=<%= billId %>" style="background-color: #2196f3; color: white; padding: 5px 10px; text-decoration: none; margin: 2px; border-radius: 3px; font-size: 12px;">View</a>
                        <a href="billing?action=printBill&billId=<%= billId %>" target="_blank" style="background-color: #ff9800; color: white; padding: 5px 10px; text-decoration: none; margin: 2px; border-radius: 3px; font-size: 12px;">Print</a>
                    </td>
                </tr>
                <%
                        } catch (Exception e) {}
                    }
                %>
            </table>
        </div>
        <%
                    } else {
        %>
        <div style="background-color: #fff3cd; padding: 15px; margin: 10px 0; border: 1px solid #ffcc00;">
            <h3>Bill History</h3>
            <p>No bills found for this customer account.</p>
        </div>
        <%
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            } else if (request.getParameter("accountNo") != null && !request.getParameter("accountNo").isEmpty()) {
        %>
        <div style="background-color: #ffcccc; padding: 15px; margin: 10px 0; border: 1px solid #ff0000;">
            <h3>Account Not Found</h3>
            <p>No customer found with account number: <strong><%= request.getParameter("accountNo") %></strong></p>
            <p>Please check the account number and try again.</p>
        </div>
        <%
            } else {
        %>
        <div style="background-color: #e6f3ff; padding: 15px; margin: 10px 0; border: 1px solid #3498db;">
            <h3>How to Use</h3>
            <p>1. Enter the customer account number in the search box above</p>
            <p>2. Click "Search" to view account details</p>
            <p>3. View customer information and recent bill history</p>
            <p>4. Use "Clear" to reset the search</p>
        </div>
        <%
            }
        %>

        <div style="text-align: center; margin-top: 30px;">
            <a href="home.jsp" style="color: #3498db; text-decoration: none;">← Back to Home</a>
        </div>
    </div>
</body>
</html>