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

@WebServlet({"/AccountServlet", "/account"})
public class AccountServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    public AccountServlet() {
        super();
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("search".equals(action)) {
            String accountNo = request.getParameter("accountNo");
            if (accountNo != null && !accountNo.trim().isEmpty()) {
                Customer customer = getCustomerByAccount(accountNo);
                if (customer != null) {
                    request.setAttribute("customer", customer);
                    List<Bill> bills = getCustomerBills(accountNo);
                    request.setAttribute("bills", bills);
                } else {
                    request.setAttribute("error", "not_found");
                }
            }
            List<Customer> allCustomers = getAllCustomers();
            request.setAttribute("allCustomers", allCustomers);
            request.getRequestDispatcher("account.jsp").forward(request, response);
        } else {
            List<Customer> allCustomers = getAllCustomers();
            request.setAttribute("allCustomers", allCustomers);
            request.getRequestDispatcher("account.jsp").forward(request, response);
        }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("add".equals(action)) {
            addCustomer(request, response);
        } else if ("update".equals(action)) {
            updateCustomer(request, response);
        }
    }
    
    private void addCustomer(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        
        String accountNo = request.getParameter("accountNo");
        String name = request.getParameter("name");
        String address = request.getParameter("address");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        
        Connection conn = null;
        PreparedStatement stmt = null;
        
        try {
            conn = Database.getConnection();
            
            PreparedStatement checkStmt = conn.prepareStatement("SELECT account_no FROM customers WHERE account_no = ?");
            checkStmt.setString(1, accountNo);
            ResultSet checkRs = checkStmt.executeQuery();
            
            if (checkRs.next()) {
                response.sendRedirect("account?error=exists");
                return;
            }
            
            String sql = "INSERT INTO customers (account_no, name, address, phone, email, created_date) VALUES (?, ?, ?, ?, ?, CURDATE())";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, accountNo);
            stmt.setString(2, name);
            stmt.setString(3, address);
            stmt.setString(4, phone);
            stmt.setString(5, email);
            
            int result = stmt.executeUpdate();
            if (result > 0) {
                response.sendRedirect("account?msg=added");
            } else {
                response.sendRedirect("account?error=add_failed");
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("account?error=add_failed");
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
        
        String accountNo = request.getParameter("accountNo");
        String name = request.getParameter("name");
        String address = request.getParameter("address");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        
        Connection conn = null;
        PreparedStatement stmt = null;
        
        try {
            conn = Database.getConnection();
            String sql = "UPDATE customers SET name=?, address=?, phone=?, email=?, updated_at=CURRENT_TIMESTAMP WHERE account_no=?";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, name);
            stmt.setString(2, address);
            stmt.setString(3, phone);
            stmt.setString(4, email);
            stmt.setString(5, accountNo);
            
            int result = stmt.executeUpdate();
            if (result > 0) {
                response.sendRedirect("account?msg=updated");
            } else {
                response.sendRedirect("account?error=update_failed");
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("account?error=update_failed");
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
            String sql = "SELECT * FROM customers ORDER BY created_date DESC";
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
    
    private List<Customer> searchCustomers(String searchAccount, String searchName) {
        List<Customer> customers = new ArrayList<>();
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        
        try {
            conn = Database.getConnection();
            String sql = "SELECT * FROM customers WHERE 1=1";
            
            if (searchAccount != null && !searchAccount.trim().isEmpty()) {
                sql += " AND account_no LIKE ?";
            }
            if (searchName != null && !searchName.trim().isEmpty()) {
                sql += " AND name LIKE ?";
            }
            sql += " ORDER BY account_no";
            
            stmt = conn.prepareStatement(sql);
            
            int paramIndex = 1;
            if (searchAccount != null && !searchAccount.trim().isEmpty()) {
                stmt.setString(paramIndex++, "%" + searchAccount + "%");
            }
            if (searchName != null && !searchName.trim().isEmpty()) {
                stmt.setString(paramIndex++, "%" + searchName + "%");
            }
            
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
    
    private void deleteCustomer(String accountNo) {
        Connection conn = null;
        PreparedStatement stmt = null;
        
        try {
            conn = Database.getConnection();
            
            PreparedStatement checkBills = conn.prepareStatement("SELECT COUNT(*) FROM bills WHERE customer_account = ?");
            checkBills.setString(1, accountNo);
            ResultSet rs = checkBills.executeQuery();
            
            if (rs.next() && rs.getInt(1) > 0) {
                return;
            }
            
            String sql = "DELETE FROM customers WHERE account_no = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, accountNo);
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
    
    private Customer getCustomerByAccount(String accountNo) {
        Customer customer = null;
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        
        try {
            conn = Database.getConnection();
            String sql = "SELECT * FROM customers WHERE account_no = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, accountNo);
            rs = stmt.executeQuery();
            
            if (rs.next()) {
                customer = new Customer();
                customer.setAccountNo(rs.getString("account_no"));
                customer.setName(rs.getString("name"));
                customer.setAddress(rs.getString("address"));
                customer.setPhone(rs.getString("phone"));
                customer.setEmail(rs.getString("email"));
                customer.setCreatedDate(rs.getString("created_date"));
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
        
        return customer;
    }
    
    private List<Bill> getCustomerBills(String accountNo) {
        List<Bill> bills = new ArrayList<>();
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        
        try {
            conn = Database.getConnection();
            String sql = "SELECT * FROM bills WHERE customer_account = ? ORDER BY bill_date DESC LIMIT 10";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, accountNo);
            rs = stmt.executeQuery();
            
            while (rs.next()) {
                Bill bill = new Bill();
                bill.setBillId(rs.getInt("bill_id"));
                bill.setCustomerAccount(rs.getString("customer_account"));
                bill.setTotalAmount(rs.getDouble("total_amount"));
                bill.setDiscountAmount(rs.getDouble("discount_amount"));
                bill.setFinalAmount(rs.getDouble("final_amount"));
                bill.setBillDate(rs.getString("bill_date"));
                bills.add(bill);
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
        
        return bills;
    }
}