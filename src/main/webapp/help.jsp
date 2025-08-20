<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Help - Pahana Edu Bookshop</title>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f5f5f5; margin: 0; padding: 0;">
    <div style="background-color: #2c3e50; color: white; padding: 20px; text-align: center; margin-bottom: 0px;">
        <h1>Pahana Edu Bookshop</h1>
        <h2>Help Section</h2>
    </div>
    
    <div style="text-align: center; padding: 12px; background-color: #34495e; margin-bottom: 20px;">
        <a href="home.jsp" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Home</a>
        <a href="customers" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Customer Management</a>
        <a href="items" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Item Management</a>
        <a href="account" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Account Details</a>
        <a href="billing" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Billing</a>
        <a href="help.jsp" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px; background-color: #2c3e50; border-radius: 3px;">Help</a>
        <a href="login.jsp" style="color: #e74c3c; text-decoration: none; margin: 0 15px; padding: 8px 12px; border: 1px solid #e74c3c; border-radius: 3px;">Logout</a>
    </div>
    
    <div style="max-width: 800px; margin: 0 auto; background-color: white; padding: 20px; border: 1px solid #ccc;">
        
        <div style="background-color: #e6f3ff; padding: 15px; margin: 15px 0; border: 1px solid #3498db;">
            <h2>System Overview</h2>
            <p>Pahana Edu Bookshop Online Billing System. Manage customers, books and bills.</p>
        </div>
        
        <h2>How to Use</h2>
        
        <div style="background-color: #f9f9f9; padding: 15px; margin: 15px 0; border: 1px solid #ccc;">
            <h3>1. Customer Management</h3>
            <p>- Add new customers</p>
            <p>- Edit customer info</p>
            <p>- View all customers</p>
            <p>- Delete customers</p>
        </div>
        
        <div style="background-color: #f9f9f9; padding: 15px; margin: 15px 0; border: 1px solid #ccc;">
            <h3>2. Item Management</h3>
            <p>- Add new books</p>
            <p>- Edit book details</p>
            <p>- View inventory</p>
            <p>- Delete books</p>
        </div>
        
        <div style="background-color: #f9f9f9; padding: 15px; margin: 15px 0; border: 1px solid #ccc;">
            <h3>3. Billing</h3>
            <p>- Select customer</p>
            <p>- Choose books</p>
            <p>- Enter quantities</p>
            <p>- Generate bill</p>
        </div>
        
        <div style="background-color: #ffffcc; padding: 15px; margin: 15px 0; border: 1px solid #ffcc00;">
            <h3>Add Customer Steps:</h3>
            <p>1. Go to Customer Management</p>
            <p>2. Click Add Customer</p>
            <p>3. Enter account number (unique)</p>
            <p>4. Enter name, phone, address</p>
            <p>5. Click Add</p>
        </div>
        
        <div style="background-color: #ccffcc; padding: 15px; margin: 15px 0; border: 1px solid #00cc00;">
            <h3>Add Book Steps:</h3>
            <p>1. Go to Item Management</p>
            <p>2. Click Add Item</p>
            <p>3. Enter item ID (unique)</p>
            <p>4. Enter title, author, price</p>
            <p>5. Enter quantity</p>
            <p>6. Click Add</p>
        </div>
        
        <div style="background-color: #ffcccc; padding: 15px; margin: 15px 0; border: 1px solid #ff0000;">
            <h3>Common Problems:</h3>
            <table style="width: 100%; border-collapse: collapse; margin: 10px 0;">
                <tr style="background-color: #34495e; color: white;">
                    <th style="border: 1px solid #ccc; padding: 8px;">Problem</th>
                    <th style="border: 1px solid #ccc; padding: 8px;">Solution</th>
                </tr>
                <tr>
                    <td style="border: 1px solid #ccc; padding: 8px;">Cannot add customer</td>
                    <td style="border: 1px solid #ccc; padding: 8px;">Account number must be unique</td>
                </tr>
                <tr>
                    <td style="border: 1px solid #ccc; padding: 8px;">Cannot add item</td>
                    <td style="border: 1px solid #ccc; padding: 8px;">Item ID must be unique</td>
                </tr>
                <tr>
                    <td style="border: 1px solid #ccc; padding: 8px;">Login failed</td>
                    <td style="border: 1px solid #ccc; padding: 8px;">Try admin/admin123</td>
                </tr>
            </table>
        </div>
        
        <div style="background-color: #e6f3ff; padding: 15px; margin: 15px 0; border: 1px solid #3498db;">
            <h3>Contact Info:</h3>
            <p><strong>Pahana Edu Bookshop</strong></p>
            <p>Phone: +94 11 234 5678</p>
            <p>Email: info@pahanaedu.lk</p>
        </div>
        
        <div style="text-align: center; margin-top: 30px;">
            <a href="home.jsp" style="color: #3498db; text-decoration: none;">← Back to Home</a>
        </div>
    </div>
</body>
</html>