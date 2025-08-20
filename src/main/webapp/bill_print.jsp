<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="java.lang.reflect.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Print Bill - Pahana Edu</title>
    <style>
        @media print {
            .no-print { display: none !important; }
            body { margin: 0; }
        }
        body { font-family: Arial, sans-serif; margin: 20px; }
        .header { text-align: center; border-bottom: 2px solid #000; padding-bottom: 10px; margin-bottom: 20px; }
        .bill-info { margin-bottom: 20px; }
        .customer-info { background-color: #f9f9f9; padding: 10px; margin-bottom: 20px; }
        .items-table { width: 100%; border-collapse: collapse; margin-bottom: 20px; }
        .items-table th, .items-table td { border: 1px solid #000; padding: 8px; }
        .items-table th { background-color: #f0f0f0; }
        .summary { border-top: 2px solid #000; padding-top: 10px; }
        .total-row { font-weight: bold; font-size: 16px; }
    </style>
    <script>
        window.onload = function() {
            window.print();
        }
    </script>
</head>
<body>
    <%
        Object billObj = request.getAttribute("bill");
        if (billObj != null) {
            try {
                Class billClass = billObj.getClass();
    %>
        <div class="header">
            <h1>PAHANA EDU BOOKSHOP</h1>
            <h2>BILL RECEIPT</h2>
        </div>
        
        <div class="bill-info">
            <p><strong>Bill No:</strong> #<%= billClass.getMethod("getBillId").invoke(billObj) %></p>
            <p><strong>Date:</strong> <%= billClass.getMethod("getBillDate").invoke(billObj) %></p>
            <p><strong>Time:</strong> <%= billClass.getMethod("getBillTime").invoke(billObj) %></p>
            <p><strong>Served By:</strong> <%= billClass.getMethod("getCreatedBy").invoke(billObj) %></p>
        </div>
        
        <div class="customer-info">
            <h3>Customer Details</h3>
            <p><strong>Account No:</strong> <%= billClass.getMethod("getCustomerAccount").invoke(billObj) %></p>
            <p><strong>Name:</strong> <%= billClass.getMethod("getCustomerName").invoke(billObj) %></p>
            <p><strong>Address:</strong> <%= billClass.getMethod("getCustomerAddress").invoke(billObj) %></p>
            <p><strong>Phone:</strong> <%= billClass.getMethod("getCustomerPhone").invoke(billObj) %></p>
        </div>
        
        <table class="items-table">
            <tr>
                <th>Item Description</th>
                <th>Qty</th>
                <th>Unit Price</th>
                <th>Total</th>
            </tr>
            <%
                List billItems = (List) billClass.getMethod("getBillItems").invoke(billObj);
                for (Object itemObj : billItems) {
                    Class itemClass = itemObj.getClass();
            %>
            <tr>
                <td><%= itemClass.getMethod("getTitle").invoke(itemObj) %></td>
                <td style="text-align: center;"><%= itemClass.getMethod("getQuantity").invoke(itemObj) %></td>
                <td style="text-align: right;">Rs. <%= String.format("%.2f", (Double) itemClass.getMethod("getPrice").invoke(itemObj)) %></td>
                <td style="text-align: right;">Rs. <%= String.format("%.2f", (Double) itemClass.getMethod("getTotal").invoke(itemObj)) %></td>
            </tr>
            <%
                }
            %>
        </table>
        
        <div class="summary">
            <table style="width: 100%; border: none;">
                <tr>
                    <td style="text-align: right; width: 70%; border: none;"><strong>Sub Total:</strong></td>
                    <td style="text-align: right; border: none;">Rs. <%= String.format("%.2f", (Double) billClass.getMethod("getTotalAmount").invoke(billObj)) %></td>
                </tr>
                <tr>
                    <td style="text-align: right; border: none;"><strong>Discount:</strong></td>
                    <td style="text-align: right; border: none;">Rs. <%= String.format("%.2f", (Double) billClass.getMethod("getDiscountAmount").invoke(billObj)) %></td>
                </tr>
                <tr class="total-row">
                    <td style="text-align: right; border-top: 2px solid #000; padding-top: 5px; border: none;"><strong>TOTAL AMOUNT:</strong></td>
                    <td style="text-align: right; border-top: 2px solid #000; padding-top: 5px; border: none;"><strong>Rs. <%= String.format("%.2f", (Double) billClass.getMethod("getFinalAmount").invoke(billObj)) %></strong></td>
                </tr>
            </table>
        </div>
        
        <div style="text-align: center; margin-top: 30px;">
            <p>Thank you for shopping with Pahana Edu Bookshop!</p>
            <p>Visit us again!</p>
        </div>
        
    <%
            } catch (Exception e) {
                e.printStackTrace();
            }
        } else {
    %>
        <div style="text-align: center; padding: 50px;">
            <h3>Bill not found!</h3>
        </div>
    <%
        }
    %>
    
    <div class="no-print" style="text-align: center; margin-top: 20px;">
        <button onclick="window.print()" style="background-color: #3498db; color: white; padding: 10px 20px; border: none; margin: 0 10px;">Print Again</button>
        <button onclick="window.close()" style="background-color: #95a5a6; color: white; padding: 10px 20px; border: none; margin: 0 10px;">Close</button>
    </div>
</body>
</html>