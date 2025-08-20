<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="java.lang.reflect.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Bill Details - Pahana Edu</title>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f5f5f5; margin: 0; padding: 0;">
    <div style="background-color: #2c3e50; color: white; padding: 20px; text-align: center; margin-bottom: 0px;">
        <h1>Pahana Edu Bookshop</h1>
        <h2>Bill Details</h2>
    </div>
    
    <div style="text-align: center; padding: 12px; background-color: #34495e; margin-bottom: 20px;">
        <a href="home.jsp" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Home</a>
        <a href="billing" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Back to Billing</a>
        <a href="login.jsp" style="color: #e74c3c; text-decoration: none; margin: 0 15px; padding: 8px 12px; border: 1px solid #e74c3c; border-radius: 3px;">Logout</a>
    </div>
    
    <div style="max-width: 800px; margin: 0 auto; background-color: white; padding: 20px; border: 1px solid #ccc;">
        <%
            Object billObj = request.getAttribute("bill");
            if (billObj != null) {
                try {
                    Class billClass = billObj.getClass();
        %>
            <div style="text-align: center; margin-bottom: 20px;">
                <h2>Bill #<%= billClass.getMethod("getBillId").invoke(billObj) %></h2>
                <p>Date: <%= billClass.getMethod("getBillDate").invoke(billObj) %> | Time: <%= billClass.getMethod("getBillTime").invoke(billObj) %></p>
            </div>
            
            <div style="background-color: #ecf0f1; padding: 15px; margin: 10px 0; border: 1px solid #ccc;">
                <h3>Customer Information</h3>
                <p><strong>Account No:</strong> <%= billClass.getMethod("getCustomerAccount").invoke(billObj) %></p>
                <p><strong>Name:</strong> <%= billClass.getMethod("getCustomerName").invoke(billObj) %></p>
                <p><strong>Address:</strong> <%= billClass.getMethod("getCustomerAddress").invoke(billObj) %></p>
                <p><strong>Phone:</strong> <%= billClass.getMethod("getCustomerPhone").invoke(billObj) %></p>
            </div>
            
            <div style="background-color: #ecf0f1; padding: 15px; margin: 10px 0; border: 1px solid #ccc;">
                <h3>Items</h3>
                <table style="width: 100%; border-collapse: collapse; border: 1px solid #ccc;">
                    <tr style="background-color: #34495e; color: white;">
                        <th style="border: 1px solid #ccc; padding: 8px;">Item</th>
                        <th style="border: 1px solid #ccc; padding: 8px;">Qty</th>
                        <th style="border: 1px solid #ccc; padding: 8px;">Price</th>
                        <th style="border: 1px solid #ccc; padding: 8px;">Total</th>
                    </tr>
                    <%
                        List billItems = (List) billClass.getMethod("getBillItems").invoke(billObj);
                        for (Object itemObj : billItems) {
                            Class itemClass = itemObj.getClass();
                    %>
                    <tr>
                        <td style="border: 1px solid #ccc; padding: 8px;"><%= itemClass.getMethod("getTitle").invoke(itemObj) %></td>
                        <td style="border: 1px solid #ccc; padding: 8px; text-align: center;"><%= itemClass.getMethod("getQuantity").invoke(itemObj) %></td>
                        <td style="border: 1px solid #ccc; padding: 8px; text-align: right;">Rs. <%= String.format("%.2f", (Double) itemClass.getMethod("getPrice").invoke(itemObj)) %></td>
                        <td style="border: 1px solid #ccc; padding: 8px; text-align: right;">Rs. <%= String.format("%.2f", (Double) itemClass.getMethod("getTotal").invoke(itemObj)) %></td>
                    </tr>
                    <%
                        }
                    %>
                </table>
            </div>
            
            <div style="background-color: #ecf0f1; padding: 15px; margin: 10px 0; border: 1px solid #ccc;">
                <h3>Bill Summary</h3>
                <table style="width: 100%;">
                    <tr>
                        <td style="width: 150px; font-weight: bold;">Total Amount:</td>
                        <td style="text-align: right; font-size: 16px;">Rs. <%= String.format("%.2f", (Double) billClass.getMethod("getTotalAmount").invoke(billObj)) %></td>
                    </tr>
                    <tr>
                        <td style="font-weight: bold;">Discount:</td>
                        <td style="text-align: right; font-size: 16px;">Rs. <%= String.format("%.2f", (Double) billClass.getMethod("getDiscountAmount").invoke(billObj)) %></td>
                    </tr>
                    <tr style="border-top: 2px solid #34495e;">
                        <td style="font-weight: bold; font-size: 18px; padding-top: 10px;">Final Amount:</td>
                        <td style="text-align: right; font-size: 18px; font-weight: bold; color: #27ae60; padding-top: 10px;">Rs. <%= String.format("%.2f", (Double) billClass.getMethod("getFinalAmount").invoke(billObj)) %></td>
                    </tr>
                </table>
            </div>
            
            <div style="text-align: center; padding: 20px;">
                <button onclick="window.open('billing?action=printBill&billId=<%= billClass.getMethod("getBillId").invoke(billObj) %>', '_blank')" style="background-color: #3498db; color: white; padding: 10px 20px; border: none; margin: 0 10px;">Print Bill</button>
                <button onclick="window.location.href='billing'" style="background-color: #27ae60; color: white; padding: 10px 20px; border: none; margin: 0 10px;">New Bill</button>
            </div>
        <%
                } catch (Exception e) {
                    e.printStackTrace();
                }
            } else {
        %>
            <div style="text-align: center; padding: 50px;">
                <h3>Bill not found!</h3>
                <a href="billing" style="color: #3498db;">Go back to billing</a>
            </div>
        <%
            }
        %>
    </div>
</body>
</html>