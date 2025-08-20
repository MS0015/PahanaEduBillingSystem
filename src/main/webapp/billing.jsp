<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Billing System - Pahana Edu</title>
    <script>
        var customers = [];
        var items = [];
        
        function loadData() {
            customers = [
                <%
                    List customers = (List) request.getAttribute("customers");
                    if (customers != null) {
                        for (int i = 0; i < customers.size(); i++) {
                            Object customerObj = customers.get(i);
                            try {
                                String accountNo = (String) customerObj.getClass().getMethod("getAccountNo").invoke(customerObj);
                                String name = (String) customerObj.getClass().getMethod("getName").invoke(customerObj);
                %>
                {id: '<%= accountNo %>', name: '<%= accountNo %> - <%= name %>'},
                <%
                            } catch (Exception e) {}
                        }
                    }
                %>
            ];
            
            items = [
                <%
                    List items = (List) request.getAttribute("items");
                    if (items != null) {
                        for (int i = 0; i < items.size(); i++) {
                            Object itemObj = items.get(i);
                            try {
                                String itemCode = (String) itemObj.getClass().getMethod("getItemCode").invoke(itemObj);
                                String itemName = (String) itemObj.getClass().getMethod("getItemName").invoke(itemObj);
                                Double price = (Double) itemObj.getClass().getMethod("getPrice").invoke(itemObj);
                                Integer quantity = (Integer) itemObj.getClass().getMethod("getQuantity").invoke(itemObj);
                %>
                {id: '<%= itemCode %>', name: '<%= itemCode %> - <%= itemName %> (Rs.<%= String.format("%.2f", price) %>) [Qty: <%= quantity %>]'},
                <%
                            } catch (Exception e) {}
                        }
                    }
                %>
            ];
        }
        
        function showCustomers(input) {
            var list = document.getElementById('customerList');
            var value = input.value.toLowerCase();
            list.innerHTML = '';
            
            if (value.length > 0) {
                for (var i = 0; i < customers.length; i++) {
                    if (customers[i].name.toLowerCase().indexOf(value) > -1) {
                        var div = document.createElement('div');
                        div.innerHTML = customers[i].name;
                        div.onclick = function() {
                            input.value = this.innerHTML;
                            document.getElementById('customerAccount').value = customers.find(c => c.name === this.innerHTML).id;
                            list.style.display = 'none';
                        };
                        div.style.padding = '8px';
                        div.style.cursor = 'pointer';
                        div.style.borderBottom = '1px solid #ccc';
                        list.appendChild(div);
                    }
                }
                list.style.display = 'block';
            } else {
                list.style.display = 'none';
            }
        }
        
        function showItems(input) {
            var list = document.getElementById('itemList' + input.id.replace('itemInput', ''));
            var value = input.value.toLowerCase();
            list.innerHTML = '';
            
            if (value.length > 0) {
                for (var i = 0; i < items.length; i++) {
                    if (items[i].name.toLowerCase().indexOf(value) > -1) {
                        var div = document.createElement('div');
                        div.innerHTML = items[i].name;
                        div.onclick = function() {
                            input.value = this.innerHTML;
                            input.parentNode.querySelector('input[name="itemId"]').value = items.find(it => it.name === this.innerHTML).id;
                            list.style.display = 'none';
                        };
                        div.style.padding = '8px';
                        div.style.cursor = 'pointer';
                        div.style.borderBottom = '1px solid #ccc';
                        list.appendChild(div);
                    }
                }
                list.style.display = 'block';
            } else {
                list.style.display = 'none';
            }
        }
        
        function addItem() {
            var table = document.getElementById('itemTable');
            var row = table.insertRow(-1);
            var rowNum = table.rows.length;
            
            row.innerHTML = '<td style="border: 1px solid #ccc; padding: 8px; position: relative;">' +
                '<input type="text" id="itemInput' + rowNum + '" placeholder="Type item name..." onkeyup="showItems(this)" style="width: 100%; padding: 5px;">' +
                '<input type="hidden" name="itemId">' +
                '<div id="itemList' + rowNum + '" style="display: none; position: absolute; top: 100%; left: 0; right: 0; background: white; border: 1px solid #ccc; max-height: 150px; overflow-y: auto; z-index: 100;"></div>' +
                '</td>' +
                '<td style="border: 1px solid #ccc; padding: 8px;">' +
                '<input type="number" name="quantity" min="1" value="1" style="width: 100%; padding: 5px;">' +
                '</td>' +
                '<td style="border: 1px solid #ccc; padding: 8px; text-align: center;">' +
                '<button type="button" onclick="removeItem(this)" style="background-color: #e74c3c; color: white; padding: 5px;">Remove</button>' +
                '</td>';
        }
        
        function removeItem(btn) {
            var row = btn.parentNode.parentNode;
            row.parentNode.removeChild(row);
        }
        
        function calculateTotal() {
            var totalAmount = 0;
            var rows = document.getElementById('itemTable').rows;
            
            for (var i = 1; i < rows.length; i++) {
                var itemInput = rows[i].querySelector('input[type="text"]');
                var qtyInput = rows[i].querySelector('input[name="quantity"]');
                
                if (itemInput && qtyInput && itemInput.value && qtyInput.value) {
                    var itemName = itemInput.value;
                    var qty = parseInt(qtyInput.value);
                    
                    for (var j = 0; j < items.length; j++) {
                        if (items[j].name === itemName) {
                            var priceMatch = items[j].name.match(/Rs\.(\d+\.\d+)/);
                            if (priceMatch) {
                                var price = parseFloat(priceMatch[1]);
                                totalAmount += price * qty;
                            }
                            break;
                        }
                    }
                }
            }
            
            var discount = parseFloat(document.querySelector('input[name="discount"]').value) || 0;
            var finalAmount = totalAmount - discount;
            
            document.getElementById('totalAmount').innerHTML = 'Rs. ' + totalAmount.toFixed(2);
            document.getElementById('discountDisplay').innerHTML = 'Rs. ' + discount.toFixed(2);
            document.getElementById('finalAmount').innerHTML = 'Rs. ' + finalAmount.toFixed(2);
            
            document.getElementById('totalSection').style.display = 'block';
        }
        
        function hideAll() {
            document.getElementById('customerList').style.display = 'none';
            var lists = document.querySelectorAll('[id^="itemList"]');
            for (var i = 0; i < lists.length; i++) {
                lists[i].style.display = 'none';
            }
        }
        
        function clearForm() {
            document.getElementById('totalSection').style.display = 'none';
        }
        
        window.onload = loadData;
        document.onclick = hideAll;
    </script>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f5f5f5; margin: 0; padding: 0;">
    <div style="background-color: #2c3e50; color: white; padding: 20px; text-align: center; margin-bottom: 0px;">
        <h1>Pahana Edu Bookshop</h1>
        <h2>Billing System</h2>
    </div>
    
    <div style="text-align: center; padding: 12px; background-color: #34495e; margin-bottom: 20px;">
        <a href="home.jsp" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Home</a>
        <a href="customers" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Customer Management</a>
        <a href="items" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Item Management</a>
        <a href="account" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Account Details</a>
        <a href="billing" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px; background-color: #2c3e50; border-radius: 3px;">Billing</a>
        <a href="help.jsp" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Help</a>
        <a href="login.jsp" style="color: #e74c3c; text-decoration: none; margin: 0 15px; padding: 8px 12px; border: 1px solid #e74c3c; border-radius: 3px;">Logout</a>
    </div>
    
    <div style="max-width: 900px; margin: 0 auto; background-color: white; padding: 20px; border: 1px solid #ccc;">

        <%
            String success = request.getParameter("success");
            String error = request.getParameter("error");
            
            if ("generated".equals(success)) {
        %>
            <div style="background-color: #ccffcc; padding: 10px; margin: 10px 0; border: 1px solid #00cc00; color: #006600;">
                Bill generated successfully! Bill ID: <%= request.getParameter("billId") %>
            </div>
        <%
            }
            
            if ("no_customer".equals(error)) {
        %>
            <div style="background-color: #ffcccc; padding: 10px; margin: 10px 0; border: 1px solid #ff0000; color: #cc0000;">Please select a customer!</div>
        <%
            } else if ("invalid_items".equals(error)) {
        %>
            <div style="background-color: #ffcccc; padding: 10px; margin: 10px 0; border: 1px solid #ff0000; color: #cc0000;">Invalid items or quantities!</div>
        <%
            } else if ("insufficient_stock".equals(error)) {
        %>
            <div style="background-color: #ffcccc; padding: 10px; margin: 10px 0; border: 1px solid #ff0000; color: #cc0000;">Insufficient stock for item: <%= request.getParameter("item") %></div>
        <%
            } else if ("no_items".equals(error)) {
        %>
            <div style="background-color: #ffcccc; padding: 10px; margin: 10px 0; border: 1px solid #ff0000; color: #cc0000;">Please add items to the bill!</div>
        <%
            } else if ("database_error".equals(error)) {
        %>
            <div style="background-color: #ffcccc; padding: 10px; margin: 10px 0; border: 1px solid #ff0000; color: #cc0000;">Database error occurred!</div>
        <%
            }
        %>

        <form action="billing" method="post">
            <input type="hidden" name="action" value="generate">
            
            <div style="background-color: #ecf0f1; padding: 15px; margin: 10px 0; border: 1px solid #ccc;">
                <h3>Customer Information</h3>
                <table style="width: 100%;">
                    <tr>
                        <td style="width: 150px;">Select Customer:</td>
                        <td style="position: relative;">
                            <input type="text" id="customerInput" placeholder="Type customer name or account number..." onkeyup="showCustomers(this)" onclick="event.stopPropagation()" style="width: 300px; padding: 8px;" required>
                            <input type="hidden" id="customerAccount" name="customerAccount">
                            <div id="customerList" style="display: none; position: absolute; top: 100%; left: 0; width: 300px; background: white; border: 1px solid #ccc; max-height: 150px; overflow-y: auto; z-index: 100;"></div>
                        </td>
                    </tr>
                </table>
            </div>
            
            <div style="background-color: #ecf0f1; padding: 15px; margin: 10px 0; border: 1px solid #ccc;">
                <h3>Items</h3>
                <button type="button" onclick="addItem()" style="background-color: #27ae60; color: white; padding: 8px 15px; border: none; margin-bottom: 10px;">+ Add Item</button>
                
                <table id="itemTable" style="width: 100%; border-collapse: collapse; border: 1px solid #ccc;">
                    <tr style="background-color: #34495e; color: white;">
                        <th style="border: 1px solid #ccc; padding: 8px; width: 60%;">Item</th>
                        <th style="border: 1px solid #ccc; padding: 8px; width: 20%;">Quantity</th>
                        <th style="border: 1px solid #ccc; padding: 8px; width: 20%;">Action</th>
                    </tr>
                    <tr>
                        <td style="border: 1px solid #ccc; padding: 8px; position: relative;">
                            <input type="text" id="itemInput1" placeholder="Type item name..." onkeyup="showItems(this)" onclick="event.stopPropagation()" style="width: 100%; padding: 5px;">
                            <input type="hidden" name="itemId">
                            <div id="itemList1" style="display: none; position: absolute; top: 100%; left: 0; right: 0; background: white; border: 1px solid #ccc; max-height: 150px; overflow-y: auto; z-index: 100;"></div>
                        </td>
                        <td style="border: 1px solid #ccc; padding: 8px;">
                            <input type="number" name="quantity" min="1" value="1" style="width: 100%; padding: 5px;">
                        </td>
                        <td style="border: 1px solid #ccc; padding: 8px; text-align: center;">
                            <button type="button" onclick="removeItem(this)" style="background-color: #e74c3c; color: white; padding: 5px;">Remove</button>
                        </td>
                    </tr>
                </table>
            </div>
            
            <div style="background-color: #ecf0f1; padding: 15px; margin: 10px 0; border: 1px solid #ccc;">
                <h3>Discount</h3>
                <table style="width: 100%;">
                    <tr>
                        <td style="width: 150px;">Discount Amount:</td>
                        <td>
                            <input type="number" name="discount" step="0.01" min="0" placeholder="0.00" style="width: 200px; padding: 8px;">
                            <span style="margin-left: 10px;">Rs.</span>
                        </td>
                    </tr>
                </table>
            </div>
            
            <div id="totalSection" style="background-color: #ecf0f1; padding: 15px; margin: 10px 0; border: 1px solid #ccc; display: none;">
                <h3>Bill Summary</h3>
                <table style="width: 100%;">
                    <tr>
                        <td style="width: 150px; font-weight: bold;">Total Amount:</td>
                        <td id="totalAmount" style="font-size: 16px;">Rs. 0.00</td>
                    </tr>
                    <tr>
                        <td style="font-weight: bold;">Discount:</td>
                        <td id="discountDisplay" style="font-size: 16px;">Rs. 0.00</td>
                    </tr>
                    <tr style="border-top: 2px solid #34495e;">
                        <td style="font-weight: bold; font-size: 18px; padding-top: 10px;">Final Amount:</td>
                        <td id="finalAmount" style="font-size: 18px; font-weight: bold; color: #27ae60; padding-top: 10px;">Rs. 0.00</td>
                    </tr>
                </table>
            </div>
            
            <div style="text-align: center; padding: 20px;">
                <button type="button" onclick="calculateTotal()" style="background-color: #3498db; color: white; padding: 10px 20px; border: none; margin: 0 10px;">Calculate Total</button>
                <button type="submit" style="background-color: #27ae60; color: white; padding: 10px 20px; border: none; margin: 0 10px;">Generate Bill</button>
                <button type="reset" onclick="clearForm()" style="background-color: #95a5a6; color: white; padding: 10px 20px; border: none; margin: 0 10px;">Clear Form</button>
            </div>
        </form>

        <%
            String billId = request.getParameter("billId");
            if (billId != null && "generated".equals(success)) {
        %>
        <div style="background-color: #e8f5e8; padding: 15px; margin: 20px 0; border: 1px solid #4caf50; text-align: center;">
            <h3 style="color: #2e7d32;">Bill Generated Successfully!</h3>
            <p>Bill ID: <strong>#<%= billId %></strong></p>
            <div style="margin-top: 15px;">
                <a href="billing?action=viewBill&billId=<%= billId %>" style="background-color: #2196f3; color: white; padding: 10px 20px; text-decoration: none; margin: 0 5px; border-radius: 3px;">View Bill</a>
                <a href="billing?action=printBill&billId=<%= billId %>" target="_blank" style="background-color: #ff9800; color: white; padding: 10px 20px; text-decoration: none; margin: 0 5px; border-radius: 3px;">Print Bill</a>
            </div>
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