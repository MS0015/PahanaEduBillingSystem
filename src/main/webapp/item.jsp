<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Item Management - Pahana Edu Bookshop</title>
    <script>
        function showModal1() {
            document.getElementById('modal1').style.display = 'block';
        }
        
        function hideModal1() {
            document.getElementById('modal1').style.display = 'none';
            document.getElementById('form1').reset();
        }
        
        function showModal2(code, name, author, cat, price, qty, isbn, pub) {
            document.getElementById('txt1').value = code;
            document.getElementById('txt2').value = name;
            document.getElementById('txt3').value = author || '';
            document.getElementById('txt4').value = cat;
            document.getElementById('txt5').value = price;
            document.getElementById('txt6').value = qty;
            document.getElementById('txt7').value = isbn || '';
            document.getElementById('txt8').value = pub || '';
            document.getElementById('modal2').style.display = 'block';
        }
        
        function hideModal2() {
            document.getElementById('modal2').style.display = 'none';
            document.getElementById('form2').reset();
        }
        
        function searchData() {
            var data = document.getElementById('searchInput').value;
            if (data.trim() === '') {
                window.location.href = 'items';
                return;
            }
            window.location.href = 'items?action=search&searchItem=' + data;
        }
        
        function clearData() {
            document.getElementById('searchInput').value = '';
            window.location.href = 'items';
        }
        
        function deleteData(code, name) {
            if (confirm('Delete item: ' + name + '?')) {
                window.location.href = 'items?action=delete&itemCode=' + code;
            }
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
        <h2>Item Management</h2>
    </div>
    
    <div style="text-align: center; padding: 12px; background-color: #34495e; margin-bottom: 20px;">
        <a href="home.jsp" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Home</a>
        <a href="customers" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Customer Management</a>
        <a href="items" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px; background-color: #2c3e50; border-radius: 3px;">Item Management</a>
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
            <div style="background-color: #ccffcc; padding: 10px; margin: 10px 0; border: 1px solid #00cc00; color: #006600;">Item added successfully!</div>
        <%
            } else if ("updated".equals(msg)) {
        %>
            <div style="background-color: #ccffcc; padding: 10px; margin: 10px 0; border: 1px solid #00cc00; color: #006600;">Item updated successfully!</div>
        <%
            } else if ("deleted".equals(msg)) {
        %>
            <div style="background-color: #ccffcc; padding: 10px; margin: 10px 0; border: 1px solid #00cc00; color: #006600;">Item deleted successfully!</div>
        <%
            }
            
            if ("exists".equals(error)) {
        %>
            <div style="background-color: #ffcccc; padding: 10px; margin: 10px 0; border: 1px solid #ff0000; color: #cc0000;">Item ID already exists!</div>
        <%
            } else if ("add_failed".equals(error)) {
        %>
            <div style="background-color: #ffcccc; padding: 10px; margin: 10px 0; border: 1px solid #ff0000; color: #cc0000;">Failed to add item!</div>
        <%
            } else if ("update_failed".equals(error)) {
        %>
            <div style="background-color: #ffcccc; padding: 10px; margin: 10px 0; border: 1px solid #ff0000; color: #cc0000;">Failed to update item!</div>
        <%
            } else if ("delete_failed".equals(error)) {
        %>
            <div style="background-color: #ffcccc; padding: 10px; margin: 10px 0; border: 1px solid #ff0000; color: #cc0000;">Failed to delete item!</div>
        <%
            }
        %>

        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; padding: 15px; background-color: #ecf0f1;">
            <div>
                <input type="text" id="searchInput" placeholder="Enter Item ID or Title" value="<%= request.getParameter("searchItem") != null ? request.getParameter("searchItem") : "" %>" style="width: 200px; padding: 8px; border: 1px solid #ccc;">
                <button type="button" onclick="searchData()" style="background-color: #3498db; color: white; padding: 8px 15px; border: none; margin: 0 5px;">Search</button>
                <button type="button" onclick="clearData()" style="background-color: #f39c12; color: white; padding: 8px 15px; border: none; margin: 0 5px;">Show All</button>
            </div>
            <button type="button" onclick="showModal1()" style="background-color: #27ae60; color: white; padding: 8px 15px; border: none;">+ Add Item</button>
        </div>

        <div style="background-color: #ecf0f1; padding: 15px; margin: 10px 0;">
            <h3>Item List</h3>
            
            <%
                List items = (List) request.getAttribute("items");
                if (items != null && items.size() > 0) {
            %>
            
            <table style="width: 100%; border-collapse: collapse; margin: 20px 0; border: 1px solid #bdc3c7;">
                <tr style="background-color: #34495e; color: white;">
                    <th style="border: 1px solid #bdc3c7; padding: 8px;">Item ID</th>
                    <th style="border: 1px solid #bdc3c7; padding: 8px;">Title</th>
                    <th style="border: 1px solid #bdc3c7; padding: 8px;">Author</th>
                    <th style="border: 1px solid #bdc3c7; padding: 8px;">Category</th>
                    <th style="border: 1px solid #bdc3c7; padding: 8px;">Price</th>
                    <th style="border: 1px solid #bdc3c7; padding: 8px;">Qty</th>
                    <th style="border: 1px solid #bdc3c7; padding: 8px;">Actions</th>
                </tr>
                <%
                    for (int i = 0; i < items.size(); i++) {
                        Object itemObj = items.get(i);
                        try {
                            String itemCode = (String) itemObj.getClass().getMethod("getItemCode").invoke(itemObj);
                            String itemName = (String) itemObj.getClass().getMethod("getItemName").invoke(itemObj);
                            String author = (String) itemObj.getClass().getMethod("getAuthor").invoke(itemObj);
                            String category = (String) itemObj.getClass().getMethod("getCategory").invoke(itemObj);
                            Double price = (Double) itemObj.getClass().getMethod("getPrice").invoke(itemObj);
                            Integer quantity = (Integer) itemObj.getClass().getMethod("getQuantity").invoke(itemObj);
                            String isbn = "";
                            String publisher = "";
                            try {
                                isbn = (String) itemObj.getClass().getMethod("getIsbn").invoke(itemObj);
                                publisher = (String) itemObj.getClass().getMethod("getPublisher").invoke(itemObj);
                            } catch (Exception e) {
                            }
                            
                            if (author == null) author = "";
                            if (isbn == null) isbn = "";
                            if (publisher == null) publisher = "";
                %>
                <tr style="background-color: <%= i % 2 == 0 ? "#f8f9fa" : "white" %>;">
                    <td style="border: 1px solid #bdc3c7; padding: 8px;"><%= itemCode %></td>
                    <td style="border: 1px solid #bdc3c7; padding: 8px;"><%= itemName %></td>
                    <td style="border: 1px solid #bdc3c7; padding: 8px;"><%= author %></td>
                    <td style="border: 1px solid #bdc3c7; padding: 8px;"><%= category %></td>
                    <td style="border: 1px solid #bdc3c7; padding: 8px; text-align: right;">Rs. <%= String.format("%.2f", price) %></td>
                    <td style="border: 1px solid #bdc3c7; padding: 8px; text-align: center;"><%= quantity %></td>
                    <td style="border: 1px solid #bdc3c7; padding: 8px;">
                        <button type="button" onclick="showModal2('<%= itemCode %>', '<%= itemName.replaceAll("'", "\\\\'") %>', '<%= author.replaceAll("'", "\\\\'") %>', '<%= category %>', '<%= price %>', '<%= quantity %>', '<%= isbn.replaceAll("'", "\\\\'") %>', '<%= publisher.replaceAll("'", "\\\\'") %>')" style="background-color: #f39c12; color: white; padding: 5px 10px; border: none; margin-right: 5px;">Edit</button>
                        <button type="button" onclick="deleteData('<%= itemCode %>', '<%= itemName.replaceAll("'", "\\\\'") %>')" style="background-color: #e74c3c; color: white; padding: 5px 10px; border: none;">Delete</button>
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
                    <th style="border: 1px solid #bdc3c7; padding: 8px;">Item ID</th>
                    <th style="border: 1px solid #bdc3c7; padding: 8px;">Title</th>
                    <th style="border: 1px solid #bdc3c7; padding: 8px;">Author</th>
                    <th style="border: 1px solid #bdc3c7; padding: 8px;">Category</th>
                    <th style="border: 1px solid #bdc3c7; padding: 8px;">Price</th>
                    <th style="border: 1px solid #bdc3c7; padding: 8px;">Qty</th>
                    <th style="border: 1px solid #bdc3c7; padding: 8px;">Actions</th>
                </tr>
                <tr>
                    <td colspan="7" style="text-align: center; padding: 40px; color: #7f8c8d;">No items found</td>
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
        <div style="background-color: white; margin: 30px auto; padding: 20px; border: 1px solid #ccc; width: 600px;">
            <h3>Add Item</h3>
            <form id="form1" action="items" method="post">
                <input type="hidden" name="action" value="add">
                <table style="width: 100%;">
                    <tr>
                        <td>Item ID:</td>
                        <td><input type="text" name="itemCode" required style="width: 200px; padding: 5px;"></td>
                        <td>Title:</td>
                        <td><input type="text" name="itemName" required style="width: 200px; padding: 5px;"></td>
                    </tr>
                    <tr>
                        <td>Author:</td>
                        <td><input type="text" name="author" style="width: 200px; padding: 5px;"></td>
                        <td>Category:</td>
                        <td>
                            <select name="category" required style="width: 200px; padding: 5px;">
                                <option value="">Select</option>
                                <option value="Programming">Programming</option>
                                <option value="Database">Database</option>
                                <option value="Web Development">Web Development</option>
                                <option value="Engineering">Engineering</option>
                                <option value="General">General</option>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <td>Price:</td>
                        <td><input type="number" name="price" step="0.01" min="0" required style="width: 200px; padding: 5px;"></td>
                        <td>Quantity:</td>
                        <td><input type="number" name="quantity" min="0" required style="width: 200px; padding: 5px;"></td>
                    </tr>
                    <tr>
                        <td>ISBN:</td>
                        <td><input type="text" name="isbn" style="width: 200px; padding: 5px;"></td>
                        <td>Publisher:</td>
                        <td><input type="text" name="publisher" style="width: 200px; padding: 5px;"></td>
                    </tr>
                    <tr>
                        <td colspan="4" style="text-align: center; padding-top: 20px;">
                            <button type="button" onclick="hideModal1()" style="background-color: #ccc; padding: 8px; margin: 5px;">Cancel</button>
                            <button type="submit" style="background-color: #27ae60; color: white; padding: 8px; margin: 5px;">Add</button>
                        </td>
                    </tr>
                </table>
            </form>
        </div>
    </div>

    <div id="modal2" style="display: none; position: fixed; left: 0; top: 0; width: 100%; height: 100%; background-color: rgba(0,0,0,0.5);">
        <div style="background-color: white; margin: 30px auto; padding: 20px; border: 1px solid #ccc; width: 600px;">
            <h3>Edit Item</h3>
            <form id="form2" action="items" method="post">
                <input type="hidden" name="action" value="edit">
                <table style="width: 100%;">
                    <tr>
                        <td>Item ID:</td>
                        <td><input type="text" id="txt1" name="editItemCode" readonly style="width: 200px; padding: 5px; background-color: #f0f0f0;"></td>
                        <td>Title:</td>
                        <td><input type="text" id="txt2" name="editItemName" required style="width: 200px; padding: 5px;"></td>
                    </tr>
                    <tr>
                        <td>Author:</td>
                        <td><input type="text" id="txt3" name="editAuthor" style="width: 200px; padding: 5px;"></td>
                        <td>Category:</td>
                        <td>
                            <select id="txt4" name="editCategory" required style="width: 200px; padding: 5px;">
                                <option value="">Select</option>
                                <option value="Programming">Programming</option>
                                <option value="Database">Database</option>
                                <option value="Web Development">Web Development</option>
                                <option value="Engineering">Engineering</option>
                                <option value="General">General</option>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <td>Price:</td>
                        <td><input type="number" id="txt5" name="editPrice" step="0.01" min="0" required style="width: 200px; padding: 5px;"></td>
                        <td>Quantity:</td>
                        <td><input type="number" id="txt6" name="editQuantity" min="0" required style="width: 200px; padding: 5px;"></td>
                    </tr>
                    <tr>
                        <td>ISBN:</td>
                        <td><input type="text" id="txt7" name="editIsbn" style="width: 200px; padding: 5px;"></td>
                        <td>Publisher:</td>
                        <td><input type="text" id="txt8" name="editPublisher" style="width: 200px; padding: 5px;"></td>
                    </tr>
                    <tr>
                        <td colspan="4" style="text-align: center; padding-top: 20px;">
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