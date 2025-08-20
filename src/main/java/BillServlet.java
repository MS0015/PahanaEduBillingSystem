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

@WebServlet({"/BillServlet", "/billing"})
public class BillServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    public BillServlet() {
        super();
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("viewBill".equals(action)) {
            viewBill(request, response);
        } else if ("printBill".equals(action)) {
            printBill(request, response);
        } else {
            loadBillData(request, response);
        }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("generate".equals(action)) {
            generateBill(request, response);
        }
    }
    
    private void loadBillData(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        List<Customer> customers = getAllCustomers();
        List<Item> items = getAllItems();
        
        request.setAttribute("customers", customers);
        request.setAttribute("items", items);
        
        System.out.println("Loaded " + customers.size() + " customers and " + items.size() + " items for billing");
        request.getRequestDispatcher("billing.jsp").forward(request, response);
    }
    
    private void generateBill(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        
        String customerAccount = request.getParameter("customerAccount");
        String[] itemIds = request.getParameterValues("itemId");
        String[] quantities = request.getParameterValues("quantity");
        String discountStr = request.getParameter("discount");
        
        if (customerAccount == null || customerAccount.trim().isEmpty()) {
            response.sendRedirect("billing?error=no_customer");
            return;
        }
        
        if (itemIds == null || quantities == null || itemIds.length != quantities.length) {
            response.sendRedirect("billing?error=invalid_items");
            return;
        }
        
        Connection conn = null;
        PreparedStatement billStmt = null;
        PreparedStatement itemStmt = null;
        PreparedStatement updateStmt = null;
        ResultSet rs = null;
        
        try {
            conn = Database.getConnection();
            conn.setAutoCommit(false);
            
            double totalAmount = 0.0;
            double discountAmount = 0.0;
            List<BillItem> billItems = new ArrayList<>();
            
            // Parse discount
            if (discountStr != null && !discountStr.trim().isEmpty()) {
                try {
                    discountAmount = Double.parseDouble(discountStr);
                } catch (NumberFormatException e) {
                    discountAmount = 0.0;
                }
            }
            
            // Process each item
            for (int i = 0; i < itemIds.length; i++) {
                if (itemIds[i] != null && !itemIds[i].trim().isEmpty() && 
                    quantities[i] != null && !quantities[i].trim().isEmpty()) {
                    
                    try {
                        int qty = Integer.parseInt(quantities[i]);
                        if (qty > 0) {
                            String sql = "SELECT * FROM items WHERE item_id = ?";
                            itemStmt = conn.prepareStatement(sql);
                            itemStmt.setString(1, itemIds[i]);
                            rs = itemStmt.executeQuery();
                            
                            if (rs.next()) {
                                int availableQty = rs.getInt("quantity");
                                double price = rs.getDouble("price");
                                String title = rs.getString("title");
                                
                                if (qty <= availableQty) {
                                    double itemTotal = price * qty;
                                    totalAmount += itemTotal;
                                    
                                    BillItem billItem = new BillItem();
                                    billItem.setItemId(itemIds[i]);
                                    billItem.setTitle(title);
                                    billItem.setQuantity(qty);
                                    billItem.setPrice(price);
                                    billItem.setTotal(itemTotal);
                                    billItems.add(billItem);
                                    
                                    // Update item quantity
                                    String updateSql = "UPDATE items SET quantity = quantity - ? WHERE item_id = ?";
                                    updateStmt = conn.prepareStatement(updateSql);
                                    updateStmt.setInt(1, qty);
                                    updateStmt.setString(2, itemIds[i]);
                                    updateStmt.executeUpdate();
                                    updateStmt.close();
                                } else {
                                    // Rollback and show error for insufficient stock
                                    conn.rollback();
                                    response.sendRedirect("billing?error=insufficient_stock&item=" + itemIds[i]);
                                    return;
                                }
                            }
                            
                            if (rs != null) rs.close();
                            if (itemStmt != null) itemStmt.close();
                        }
                    } catch (NumberFormatException e) {
                        System.out.println("Invalid quantity: " + quantities[i]);
                    }
                }
            }
            
            if (billItems.size() > 0) {
                double finalAmount = totalAmount - discountAmount;
                
                // Insert bill record
                String billSql = "INSERT INTO bills (customer_account, total_amount, discount_amount, final_amount, created_by) VALUES (?, ?, ?, ?, ?)";
                billStmt = conn.prepareStatement(billSql, PreparedStatement.RETURN_GENERATED_KEYS);
                billStmt.setString(1, customerAccount);
                billStmt.setDouble(2, totalAmount);
                billStmt.setDouble(3, discountAmount);
                billStmt.setDouble(4, finalAmount);
                
                String username = "user";
                if (request.getSession().getAttribute("username") != null) {
                    username = request.getSession().getAttribute("username").toString();
                }
                billStmt.setString(5, username);
                billStmt.executeUpdate();
                
                // Get generated bill ID
                ResultSet generatedKeys = billStmt.getGeneratedKeys();
                int billId = 0;
                if (generatedKeys.next()) {
                    billId = generatedKeys.getInt(1);
                }
                
                // Insert bill items
                for (BillItem billItem : billItems) {
                    String itemSql = "INSERT INTO bill_items (bill_id, item_id, item_title, quantity, unit_price, total_price) VALUES (?, ?, ?, ?, ?, ?)";
                    PreparedStatement itemInsertStmt = conn.prepareStatement(itemSql);
                    itemInsertStmt.setInt(1, billId);
                    itemInsertStmt.setString(2, billItem.getItemId());
                    itemInsertStmt.setString(3, billItem.getTitle());
                    itemInsertStmt.setInt(4, billItem.getQuantity());
                    itemInsertStmt.setDouble(5, billItem.getPrice());
                    itemInsertStmt.setDouble(6, billItem.getTotal());
                    itemInsertStmt.executeUpdate();
                    itemInsertStmt.close();
                }
                
                conn.commit();
                System.out.println("Bill generated successfully: " + billId);
                response.sendRedirect("billing?success=generated&billId=" + billId);
            } else {
                conn.rollback();
                response.sendRedirect("billing?error=no_items");
            }
            
        } catch (SQLException e) {
            try {
                if (conn != null) conn.rollback();
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            System.out.println("SQL Error in bill generation: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect("billing?error=database_error");
        } finally {
            try {
                if (conn != null) conn.setAutoCommit(true);
                if (rs != null) rs.close();
                if (billStmt != null) billStmt.close();
                if (itemStmt != null) itemStmt.close();
                if (updateStmt != null) updateStmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
    
    private void viewBill(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String billIdStr = request.getParameter("billId");
        if (billIdStr == null || billIdStr.trim().isEmpty()) {
            response.sendRedirect("billing?error=no_bill_id");
            return;
        }
        
        try {
            int billId = Integer.parseInt(billIdStr);
            Bill bill = getBillDetails(billId);
            
            if (bill != null) {
                request.setAttribute("bill", bill);
                request.getRequestDispatcher("bill_view.jsp").forward(request, response);
            } else {
                response.sendRedirect("billing?error=bill_not_found");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("billing?error=invalid_bill_id");
        }
    }
    
    private void printBill(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String billIdStr = request.getParameter("billId");
        if (billIdStr == null || billIdStr.trim().isEmpty()) {
            response.sendRedirect("billing?error=no_bill_id");
            return;
        }
        
        try {
            int billId = Integer.parseInt(billIdStr);
            Bill bill = getBillDetails(billId);
            
            if (bill != null) {
                request.setAttribute("bill", bill);
                request.getRequestDispatcher("bill_print.jsp").forward(request, response);
            } else {
                response.sendRedirect("billing?error=bill_not_found");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("billing?error=invalid_bill_id");
        }
    }
    
    private Bill getBillDetails(int billId) {
        Bill bill = null;
        Connection conn = null;
        PreparedStatement billStmt = null;
        PreparedStatement itemsStmt = null;
        ResultSet billRs = null;
        ResultSet itemsRs = null;
        
        try {
            conn = Database.getConnection();
            
            // Get bill details
            String billSql = "SELECT b.*, c.name, c.address, c.phone FROM bills b " +
                            "JOIN customers c ON b.customer_account = c.account_no WHERE b.bill_id = ?";
            billStmt = conn.prepareStatement(billSql);
            billStmt.setInt(1, billId);
            billRs = billStmt.executeQuery();
            
            if (billRs.next()) {
                bill = new Bill();
                bill.setBillId(billRs.getInt("bill_id"));
                bill.setCustomerAccount(billRs.getString("customer_account"));
                bill.setCustomerName(billRs.getString("name"));
                bill.setCustomerAddress(billRs.getString("address"));
                bill.setCustomerPhone(billRs.getString("phone"));
                bill.setTotalAmount(billRs.getDouble("total_amount"));
                bill.setDiscountAmount(billRs.getDouble("discount_amount"));
                bill.setFinalAmount(billRs.getDouble("final_amount"));
                bill.setBillDate(billRs.getString("bill_date"));
                bill.setBillTime(billRs.getString("bill_time"));
                bill.setCreatedBy(billRs.getString("created_by"));
                
                // Get bill items
                String itemsSql = "SELECT * FROM bill_items WHERE bill_id = ?";
                itemsStmt = conn.prepareStatement(itemsSql);
                itemsStmt.setInt(1, billId);
                itemsRs = itemsStmt.executeQuery();
                
                List<BillItem> billItems = new ArrayList<>();
                while (itemsRs.next()) {
                    BillItem item = new BillItem();
                    item.setItemId(itemsRs.getString("item_id"));
                    item.setTitle(itemsRs.getString("item_title"));
                    item.setQuantity(itemsRs.getInt("quantity"));
                    item.setPrice(itemsRs.getDouble("unit_price"));
                    item.setTotal(itemsRs.getDouble("total_price"));
                    billItems.add(item);
                }
                bill.setBillItems(billItems);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (itemsRs != null) itemsRs.close();
                if (billRs != null) billRs.close();
                if (itemsStmt != null) itemsStmt.close();
                if (billStmt != null) billStmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        
        return bill;
    }
    
    private List<Customer> getAllCustomers() {
        List<Customer> customers = new ArrayList<>();
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        
        try {
            conn = Database.getConnection();
            String sql = "SELECT * FROM customers ORDER BY name";
            stmt = conn.prepareStatement(sql);
            rs = stmt.executeQuery();
            
            while (rs.next()) {
                Customer customer = new Customer();
                customer.setAccountNo(rs.getString("account_no"));
                customer.setName(rs.getString("name"));
                customer.setAddress(rs.getString("address"));
                customer.setPhone(rs.getString("phone"));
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
    
    private List<Item> getAllItems() {
        List<Item> items = new ArrayList<>();
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        
        try {
            conn = Database.getConnection();
            String sql = "SELECT * FROM items WHERE quantity > 0 ORDER BY title";
            stmt = conn.prepareStatement(sql);
            rs = stmt.executeQuery();
            
            while (rs.next()) {
                Item item = new Item();
                item.setItemCode(rs.getString("item_id"));
                item.setItemName(rs.getString("title"));
                item.setAuthor(rs.getString("author"));
                item.setPrice(rs.getDouble("price"));
                item.setQuantity(rs.getInt("quantity"));
                item.setCategory(rs.getString("category"));
                items.add(item);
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
        
        return items;
    }
}