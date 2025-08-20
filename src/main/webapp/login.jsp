<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Pahana Edu Bookshop - Login</title>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f5f5f5; margin: 0; padding: 20px;">
    <div style="max-width: 400px; margin: 100px auto; background-color: white; padding: 30px; border: 1px solid #ccc;">
        <h1 style="text-align: center; color: #333; margin-bottom: 10px;">Pahana Edu Bookshop</h1>
        <h2 style="text-align: center; color: #666; margin-bottom: 30px;">Login</h2>
        
        <% if (request.getParameter("error") != null) { %>
            <div style="background-color: #ffcccc; padding: 10px; margin-bottom: 20px; border: 1px solid #ff0000; color: #cc0000;">
                Invalid username or password!
            </div>
        <% } %>
        
        <form action="LoginServlet" method="post">
            <table style="width: 100%;">
                <tr>
                    <td style="padding: 10px 0;">Username:</td>
                    <td><input type="text" name="username" required style="width: 200px; padding: 8px; border: 1px solid #ccc;"></td>
                </tr>
                <tr>
                    <td style="padding: 10px 0;">Password:</td>
                    <td><input type="password" name="password" required style="width: 200px; padding: 8px; border: 1px solid #ccc;"></td>
                </tr>
                <tr>
                    <td></td>
                    <td style="padding-top: 20px;">
                        <input type="submit" value="Login" style="background-color: #3498db; color: white; padding: 10px 30px; border: none; cursor: pointer;">
                    </td>
                </tr>
            </table>
        </form>
        
        <div style="margin-top: 30px; padding: 15px; background-color: #e6f3ff; border: 1px solid #3498db;">
            <h3 style="margin-top: 0; color: #333;">Demo Login:</h3>
            <p style="margin: 5px 0;"><strong>Username:</strong> admin <strong>Password:</strong> admin123</p>
            <p style="margin: 5px 0;"><strong>Username:</strong> user1 <strong>Password:</strong> pass123</p>
        </div>
    </div>
</body>
</html>