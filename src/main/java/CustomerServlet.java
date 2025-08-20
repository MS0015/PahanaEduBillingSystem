import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

@WebServlet({"/CustomerServlet", "/customers"})
public class CustomerServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    public CustomerServlet() {
        super();
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("search".equals(action)) {
            String searchAccount = request.getParameter("searchAccount");
            List<Customer> customers = searchCustomers(searchAccount);
            request.setAttribute("customers", customers);
            request.setAttribute("searchTerm", searchAccount);
            request.getRequestDispatcher("customer.jsp").forward(request, response);
        } else if ("delete".equals(action)) {
            String accountNumber = request.getParameter("accountNumber");
            deleteCustomer(accountNumber);
            response.sendRedirect("CustomerServlet?msg=deleted");
        } else {
            List<Customer> customers = getAllCustomers();
            request.setAttribute("customers", customers);
            request.getRequestDispatcher("customer.jsp").forward(request, response);
        }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("add".equals(action)) {
            addCustomer(request, response);
        } else if ("edit".equals(action)) {
            updateCustomer(request, response);
        }
    }
    
    private void addCustomer(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        
        String accountNumber = request.getParameter("accountNumber");
        String customerName = request.getParameter("customerName");
        String address = request.getParameter("address");
        String telephone = request.getParameter("telephone");
        String email = request.getParameter("email");
        
        Connection conn = null;
        PreparedStatement stmt = null;
        
        try {
            conn = Database.getConnection();
            String sql = "INSERT INTO customers (account_no, name, address, phone, email, created_date) VALUES (?, ?, ?, ?, ?, CURDATE())";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, accountNumber);
            stmt.setString(2, customerName);
            stmt.setString(3, address);
            stmt.setString(4, telephone);
            stmt.setString(5, email);
            
            int result = stmt.executeUpdate();
            if (result > 0) {
                response.sendRedirect("CustomerServlet?msg=added");
            } else {
                response.sendRedirect("CustomerServlet?error=add_failed");
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("CustomerServlet?error=add_failed");
        } finally {
            try {
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
    
    private void updateCustomer(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        
        String accountNumber = request.getParameter("editAccountNumber");
        String customerName = request.getParameter("editCustomerName");
        String address = request.getParameter("editAddress");
        String telephone = request.getParameter("editTelephone");
        String email = request.getParameter("editEmail");
        
        Connection conn = null;
        PreparedStatement stmt = null;
        
        try {
            conn = Database.getConnection();
            String sql = "UPDATE customers SET name=?, address=?, phone=?, email=? WHERE account_no=?";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, customerName);
            stmt.setString(2, address);
            stmt.setString(3, telephone);
            stmt.setString(4, email);
            stmt.setString(5, accountNumber);
            
            int result = stmt.executeUpdate();
            if (result > 0) {
                response.sendRedirect("CustomerServlet?msg=updated");
            } else {
                response.sendRedirect("CustomerServlet?error=update_failed");
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("CustomerServlet?error=update_failed");
        } finally {
            try {
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
    
    private List<Customer> getAllCustomers() {
        List<Customer> customers = new ArrayList<>();
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        
        try {
            conn = Database.getConnection();
            String sql = "SELECT * FROM customers ORDER BY account_no";
            stmt = conn.prepareStatement(sql);
            rs = stmt.executeQuery();
            
            while (rs.next()) {
                Customer customer = new Customer();
                customer.setAccountNo(rs.getString("account_no"));
                customer.setName(rs.getString("name"));
                customer.setAddress(rs.getString("address"));
                customer.setPhone(rs.getString("phone"));
                customer.setEmail(rs.getString("email"));
                customer.setCreatedDate(rs.getString("created_date"));
                customers.add(customer);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        
        return customers;
    }
    
    private List<Customer> searchCustomers(String searchAccount) {
        List<Customer> customers = new ArrayList<>();
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        
        try {
            conn = Database.getConnection();
            String sql = "SELECT * FROM customers WHERE account_no LIKE ? ORDER BY account_no";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, "%" + searchAccount + "%");
            rs = stmt.executeQuery();
            
            while (rs.next()) {
                Customer customer = new Customer();
                customer.setAccountNo(rs.getString("account_no"));
                customer.setName(rs.getString("name"));
                customer.setAddress(rs.getString("address"));
                customer.setPhone(rs.getString("phone"));
                customer.setEmail(rs.getString("email"));
                customer.setCreatedDate(rs.getString("created_date"));
                customers.add(customer);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        
        return customers;
    }
    
    private void deleteCustomer(String accountNumber) {
        Connection conn = null;
        PreparedStatement stmt = null;
        
        try {
            conn = Database.getConnection();
            String sql = "DELETE FROM customers WHERE account_no = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, accountNumber);
            stmt.executeUpdate();
            
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}