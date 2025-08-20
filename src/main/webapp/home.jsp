<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Pahana Edu Bookshop - Home</title>
</head>
<body style="font-family: Arial, sans-serif; margin: 0; padding: 0; background-color: #f5f5f5;">
    <div style="background-color: #2c3e50; color: white; padding: 20px; text-align: center; margin-bottom: 0px;">
        <h1>Pahana Edu Bookshop</h1>
        <h2>Online Billing System</h2>
    </div>
    
    <div style="text-align: center; padding: 12px; background-color: #34495e; margin-bottom: 30px;">
        <a href="home.jsp" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px; background-color: #2c3e50; border-radius: 3px;">Home</a>
        <a href="customers" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Customer Management</a>
        <a href="items" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Item Management</a>
        <a href="account" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Account Details</a>
        <a href="billing" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Billing</a>
        <a href="help.jsp" style="color: white; text-decoration: none; margin: 0 15px; padding: 8px 12px;">Help</a>
        <a href="login.jsp" style="color: #e74c3c; text-decoration: none; margin: 0 15px; padding: 8px 12px; border: 1px solid #e74c3c; border-radius: 3px;">Logout</a>
    </div>

    <div style="background-color: white; padding: 30px; border: 1px solid #ccc; max-width: 600px; margin: 20px auto;">
        <div style="text-align: center; margin-bottom: 30px; color: #333;">
            <h2>Welcome, <%= session.getAttribute("username") %>!</h2>
            <p>Select option:</p>
        </div>

        <table style="width: 100%; border-spacing: 10px;">
            <tr>
                <td><a href="customers" style="display: block; width: 100%; padding: 15px; background-color: #3498db; color: white; text-decoration: none; text-align: center; border: none;">Customer Management</a></td>
            </tr>
            <tr>
                <td><a href="items" style="display: block; width: 100%; padding: 15px; background-color: #3498db; color: white; text-decoration: none; text-align: center; border: none;">Item Management</a></td>
            </tr>
            <tr>
                <td><a href="account" style="display: block; width: 100%; padding: 15px; background-color: #3498db; color: white; text-decoration: none; text-align: center; border: none;">Display Account Details</a></td>
            </tr>
            <tr>
                <td><a href="billing" style="display: block; width: 100%; padding: 15px; background-color: #3498db; color: white; text-decoration: none; text-align: center; border: none;">Calculate and Print Bill</a></td>
            </tr>
            <tr>
                <td><a href="help.jsp" style="display: block; width: 100%; padding: 15px; background-color: #3498db; color: white; text-decoration: none; text-align: center; border: none;">Help Section</a></td>
            </tr>
            <tr>
                <td style="text-align: center; padding-top: 20px;">
                    <a href="login.jsp" style="color: #e74c3c; text-decoration: none;">Logout</a>
                </td>
            </tr>
        </table>
    </div>
</body>
</html>