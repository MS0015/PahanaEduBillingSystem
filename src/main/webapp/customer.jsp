<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Customer Management - Pahana Edu Bookshop</title>
    <script>
        function showModal1() {
            document.getElementById('modal1').style.display = 'block';
        }
        
        function hideModal1() {
            document.getElementById('modal1').style.display = 'none';
            document.getElementById('form1').reset();
        }
        
        function showModal2(acc, name, phone, email, addr) {
            document.getElementById('txt1').value = acc;
            document.getElementById('txt2').value = name;
            document.getElementById('txt3').value = phone;
            document.getElementById('txt4').value = email || '';
            document.getElementById('txt5').value = addr;
            document.getElementById('modal2').style.display = 'block';
        }
        
        function hideModal2() {
            document.getElementById('modal2').style.display = 'none';
            document.getElementById('form2').reset();
        }
        
        function searchData() {
            var data = document.getElementById('searchInput').value;
            if (data.trim() === '') {
                window.location.href = 'customers';
                return;
            }
            window.location.href = 'customers?action=search&searchAccount=' + data;
        }
        
        function deleteData(acc, name) {
            if (confirm('Delete customer: ' + name + '?')) {
                window.location.href = 'customers?action=delete&accountNumber=' + acc;
            }
        }
        
        function clearData() {
            document.getElementById('searchInput').value = '';
            window.location.href = 'customers';
        }
        
        window.onclick = function(event) {
            var m1 = document.getElementById('modal1');
            var m2 = document.getElementById('modal2');
            if (event.target == m1) {
                hideModal1();
            }
            if (event.target == m2) {
                hideModal2();
            }
        }
    </script>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f5f5f5; margin: 0; padding: 0;">
    <div style="background-color: #2c3e50; color: white; padding: 20px; text-align: center; margin-bottom: 0px;">
        <h1>Pahana Edu Bookshop</h1>
        <h2>Customer Management</h2>
    </div>
    
    <div style="text-align: center; padding: 12px; background-color: #34495e; margin-bottom: 20px;">
        <a href="home.jsp" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Home</a>
        <a href="customers" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px; background-color: #2c3e50; border-radius: 3px;">Customer Management</a>
        <a href="items" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Item Management</a>
        <a href="account" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Account Details</a>
        <a href="billing" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Billing</a>
        <a href="help.jsp" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Help</a>
        <a href="login.jsp" style="color: #e74c3c; text-decoration: none; margin: 0 15px; padding: 8px 12px; border: 1px solid #e74c3c; border-radius: 3px;">Logout</a>
    </div>
    
    <div style="max-width: 1000px; margin: 0 auto; background-color: white; padding: 20px; border: 1px solid #ccc;">

        <%
            String msg = request.getParameter("msg");
            String error = request.getParameter("error");
            
            if ("added".equals(msg)) {
        %>
            <div style="background-color: #ccffcc; padding: 10px; margin: 10px 0; border: 1px solid #00cc00; color: #006600;">Customer added successfully!</div>
        <%
            } else if ("updated".equals(msg)) {
        %>
            <div style="background-color: #ccffcc; padding: 10px; margin: 10px 0; border: 1px solid #00cc00; color: #006600;">Customer updated successfully!</div>
        <%
            } else if ("deleted".equals(msg)) {
        %>
            <div style="background-color: #ccffcc; padding: 10px; margin: 10px 0; border: 1px solid #00cc00; color: #006600;">Customer deleted successfully!</div>
        <%
            }
            
            if ("exists".equals(error)) {
        %>
            <div style="background-color: #ffcccc; padding: 10px; margin: 10px 0; border: 1px solid #ff0000; color: #cc0000;">Account number already exists!</div>
        <%
            } else if ("add_failed".equals(error)) {
        %>
            <div style="background-color: #ffcccc; padding: 10px; margin: 10px 0; border: 1px solid #ff0000; color: #cc0000;">Failed to add customer!</div>
        <%
            } else if ("update_failed".equals(error)) {
        %>
            <div style="background-color: #ffcccc; padding: 10px; margin: 10px 0; border: 1px solid #ff0000; color: #cc0000;">Failed to update customer!</div>
        <%
            } else if ("delete_failed".equals(error)) {
        %>
            <div style="background-color: #ffcccc; padding: 10px; margin: 10px 0; border: 1px solid #ff0000; color: #cc0000;">Failed to delete customer!</div>
        <%
            }
        %>

        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; padding: 15px; background-color: #ecf0f1;">
            <div>
                <input type="text" id="searchInput" placeholder="Enter Account Number" value="<%= request.getParameter("searchAccount") != null ? request.getParameter("searchAccount") : "" %>" style="width: 200px; padding: 8px; border: 1px solid #ccc;">
                <button type="button" onclick="searchData()" style="background-color: #3498db; color: white; padding: 8px 15px; border: none; margin: 0 5px;">Search</button>
                <button type="button" onclick="clearData()" style="background-color: #f39c12; color: white; padding: 8px 15px; border: none; margin: 0 5px;">Show All</button>
            </div>
            <button type="button" onclick="showModal1()" style="background-color: #27ae60; color: white; padding: 8px 15px; border: none;">+ Add Customer</button>
        </div>

        <div style="background-color: #ecf0f1; padding: 15px; margin: 10px 0;">
            <h3>Customer List</h3>
            
            <%
                List customers = (List) request.getAttribute("customers");
                if (customers != null && customers.size() > 0) {
            %>
            
            <table style="width: 100%; border-collapse: collapse; margin: 20px 0; border: 1px solid #bdc3c7;">
                <tr style="background-color: #34495e; color: white;">
                    <th style="border: 1px solid #bdc3c7; padding: 8px;">Account No</th>
                    <th style="border: 1px solid #bdc3c7; padding: 8px;">Name</th>
                    <th style="border: 1px solid #bdc3c7; padding: 8px;">Phone</th>
                    <th style="border: 1px solid #bdc3c7; padding: 8px;">Email</th>
                    <th style="border: 1px solid #bdc3c7; padding: 8px;">Address</th>
                    <th style="border: 1px solid #bdc3c7; padding: 8px;">Actions</th>
                </tr>
                <%
                    for (int i = 0; i < customers.size(); i++) {
                        Object customerObj = customers.get(i);
                        try {
                            String accountNo = (String) customerObj.getClass().getMethod("getAccountNo").invoke(customerObj);
                            String name = (String) customerObj.getClass().getMethod("getName").invoke(customerObj);
                            String phone = (String) customerObj.getClass().getMethod("getPhone").invoke(customerObj);
                            String email = (String) customerObj.getClass().getMethod("getEmail").invoke(customerObj);
                            String address = (String) customerObj.getClass().getMethod("getAddress").invoke(customerObj);
                            
                            if (email == null) email = "";
                            if (address == null) address = "";
                            if (phone == null) phone = "";
                %>
                <tr style="background-color: <%= i % 2 == 0 ? "#f8f9fa" : "white" %>;">
                    <td style="border: 1px solid #bdc3c7; padding: 8px;"><%= accountNo %></td>
                    <td style="border: 1px solid #bdc3c7; padding: 8px;"><%= name %></td>
                    <td style="border: 1px solid #bdc3c7; padding: 8px;"><%= phone %></td>
                    <td style="border: 1px solid #bdc3c7; padding: 8px;"><%= email %></td>
                    <td style="border: 1px solid #bdc3c7; padding: 8px;"><%= address.length() > 30 ? address.substring(0, 30) + "..." : address %></td>
                    <td style="border: 1px solid #bdc3c7; padding: 8px;">
                        <button type="button" onclick="showModal2('<%= accountNo %>', '<%= name %>', '<%= phone %>', '<%= email %>', '<%= address %>')" style="background-color: #f39c12; color: white; padding: 5px 10px; border: none; margin-right: 5px;">Edit</button>
                        <button type="button" onclick="deleteData('<%= accountNo %>', '<%= name %>')" style="background-color: #e74c3c; color: white; padding: 5px 10px; border: none;">Delete</button>
                    </td>
                </tr>
                <%
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    }
                %>
            </table>
            
            <%
                } else {
            %>
            <table style="width: 100%; border-collapse: collapse; margin: 20px 0; border: 1px solid #bdc3c7;">
                <tr style="background-color: #34495e; color: white;">
                    <th style="border: 1px solid #bdc3c7; padding: 8px;">Account No</th>
                    <th style="border: 1px solid #bdc3c7; padding: 8px;">Name</th>
                    <th style="border: 1px solid #bdc3c7; padding: 8px;">Phone</th>
                    <th style="border: 1px solid #bdc3c7; padding: 8px;">Email</th>
                    <th style="border: 1px solid #bdc3c7; padding: 8px;">Address</th>
                    <th style="border: 1px solid #bdc3c7; padding: 8px;">Actions</th>
                </tr>
                <tr>
                    <td colspan="6" style="text-align: center; padding: 40px; color: #7f8c8d;">No customers found</td>
                </tr>
            </table>
            <%
                }
            %>
        </div>

        <div style="text-align: center; margin-top: 30px;">
            <a href="home.jsp" style="color: #3498db; text-decoration: none;">← Back to Main Menu</a>
        </div>
    </div>

    <div id="modal1" style="display: none; position: fixed; left: 0; top: 0; width: 100%; height: 100%; background-color: rgba(0,0,0,0.5);">
        <div style="background-color: white; margin: 50px auto; padding: 20px; border: 1px solid #ccc; width: 500px;">
            <h3>Add Customer</h3>
            <form id="form1" action="customers" method="post">
                <input type="hidden" name="action" value="add">
                <table style="width: 100%;">
                    <tr>
                        <td>Account Number:</td>
                        <td><input type="text" name="accountNumber" required style="width: 200px; padding: 5px;"></td>
                    </tr>
                    <tr>
                        <td>Name:</td>
                        <td><input type="text" name="customerName" required style="width: 200px; padding: 5px;"></td>
                    </tr>
                    <tr>
                        <td>Phone:</td>
                        <td><input type="text" name="telephone" required style="width: 200px; padding: 5px;"></td>
                    </tr>
                    <tr>
                        <td>Email:</td>
                        <td><input type="text" name="email" style="width: 200px; padding: 5px;"></td>
                    </tr>
                    <tr>
                        <td>Address:</td>
                        <td><textarea name="address" required style="width: 200px; height: 60px; padding: 5px;"></textarea></td>
                    </tr>
                    <tr>
                        <td></td>
                        <td>
                            <button type="button" onclick="hideModal1()" style="background-color: #ccc; padding: 8px; margin: 5px;">Cancel</button>
                            <button type="submit" style="background-color: #27ae60; color: white; padding: 8px; margin: 5px;">Add</button>
                        </td>
                    </tr>
                </table>
            </form>
        </div>
    </div>

    <div id="modal2" style="display: none; position: fixed; left: 0; top: 0; width: 100%; height: 100%; background-color: rgba(0,0,0,0.5);">
        <div style="background-color: white; margin: 50px auto; padding: 20px; border: 1px solid #ccc; width: 500px;">
            <h3>Edit Customer</h3>
            <form id="form2" action="customers" method="post">
                <input type="hidden" name="action" value="edit">
                <table style="width: 100%;">
                    <tr>
                        <td>Account Number:</td>
                        <td><input type="text" id="txt1" name="editAccountNumber" readonly style="width: 200px; padding: 5px; background-color: #f0f0f0;"></td>
                    </tr>
                    <tr>
                        <td>Name:</td>
                        <td><input type="text" id="txt2" name="editCustomerName" required style="width: 200px; padding: 5px;"></td>
                    </tr>
                    <tr>
                        <td>Phone:</td>
                        <td><input type="text" id="txt3" name="editTelephone" required style="width: 200px; padding: 5px;"></td>
                    </tr>
                    <tr>
                        <td>Email:</td>
                        <td><input type="text" id="txt4" name="editEmail" style="width: 200px; padding: 5px;"></td>
                    </tr>
                    <tr>
                        <td>Address:</td>
                        <td><textarea id="txt5" name="editAddress" required style="width: 200px; height: 60px; padding: 5px;"></textarea></td>
                    </tr>
                    <tr>
                        <td></td>
                        <td>
                            <button type="button" onclick="hideModal2()" style="background-color: #ccc; padding: 8px; margin: 5px;">Cancel</button>
                            <button type="submit" style="background-color: #27ae60; color: white; padding: 8px; margin: 5px;">Update</button>
                        </td>
                    </tr>
                </table>
            </form>
        </div>
    </div>
</body>
</html>