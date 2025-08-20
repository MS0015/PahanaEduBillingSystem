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

@WebServlet({"/ItemServlet", "/items"})
public class ItemServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    public ItemServlet() {
        super();
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("search".equals(action)) {
            String searchItem = request.getParameter("searchItem");
            List<Item> items = searchItems(searchItem);
            request.setAttribute("items", items);
            request.setAttribute("searchTerm", searchItem);
            System.out.println("Search results: " + items.size() + " items found");
            request.getRequestDispatcher("item.jsp").forward(request, response);
        } else if ("delete".equals(action)) {
            String itemCode = request.getParameter("itemCode");
            deleteItem(itemCode);
            response.sendRedirect("items?msg=deleted");
        } else {
            List<Item> items = getAllItems();
            request.setAttribute("items", items);
            System.out.println("Loading all items: " + items.size() + " items found");
            request.getRequestDispatcher("item.jsp").forward(request, response);
        }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("add".equals(action)) {
            addItem(request, response);
        } else if ("edit".equals(action)) {
            updateItem(request, response);
        }
    }
    
    private void addItem(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        
        String itemId = request.getParameter("itemCode");
        String title = request.getParameter("itemName");
        String author = request.getParameter("author");
        String category = request.getParameter("category");
        String priceStr = request.getParameter("price");
        String quantityStr = request.getParameter("quantity");
        String isbn = request.getParameter("isbn");
        String publisher = request.getParameter("publisher");
        
        Connection conn = null;
        PreparedStatement stmt = null;
        
        try {
            double price = Double.parseDouble(priceStr);
            int quantity = Integer.parseInt(quantityStr);
            
            conn = Database.getConnection();
            String sql = "INSERT INTO items (item_id, title, author, price, quantity, category, isbn, publisher) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, itemId);
            stmt.setString(2, title);
            stmt.setString(3, author);
            stmt.setDouble(4, price);
            stmt.setInt(5, quantity);
            stmt.setString(6, category);
            stmt.setString(7, isbn);
            stmt.setString(8, publisher);
            
            int result = stmt.executeUpdate();
            if (result > 0) {
                response.sendRedirect("items?msg=added");
            } else {
                response.sendRedirect("items?error=add_failed");
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect("items?error=invalid_number");
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("items?error=add_failed");
        } finally {
            try {
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
    
    private void updateItem(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        
        String itemId = request.getParameter("editItemCode");
        String title = request.getParameter("editItemName");
        String author = request.getParameter("editAuthor");
        String category = request.getParameter("editCategory");
        String priceStr = request.getParameter("editPrice");
        String quantityStr = request.getParameter("editQuantity");
        String isbn = request.getParameter("editIsbn");
        String publisher = request.getParameter("editPublisher");
        
        Connection conn = null;
        PreparedStatement stmt = null;
        
        try {
            double price = Double.parseDouble(priceStr);
            int quantity = Integer.parseInt(quantityStr);
            
            conn = Database.getConnection();
            String sql = "UPDATE items SET title=?, author=?, price=?, quantity=?, category=?, isbn=?, publisher=? WHERE item_id=?";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, title);
            stmt.setString(2, author);
            stmt.setDouble(3, price);
            stmt.setInt(4, quantity);
            stmt.setString(5, category);
            stmt.setString(6, isbn);
            stmt.setString(7, publisher);
            stmt.setString(8, itemId);
            
            int result = stmt.executeUpdate();
            if (result > 0) {
                response.sendRedirect("items?msg=updated");
            } else {
                response.sendRedirect("items?error=update_failed");
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect("items?error=invalid_number");
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("items?error=update_failed");
        } finally {
            try {
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
    
    private List<Item> getAllItems() {
        List<Item> items = new ArrayList<>();
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        
        try {
            conn = Database.getConnection();
            System.out.println("Database connection established for items");
            String sql = "SELECT * FROM items ORDER BY item_id";
            stmt = conn.prepareStatement(sql);
            rs = stmt.executeQuery();
            
            while (rs.next()) {
                Item item = new Item();
                item.setItemCode(rs.getString("item_id"));
                item.setItemName(rs.getString("title"));
                item.setAuthor(rs.getString("author"));
                item.setCategory(rs.getString("category"));
                item.setPrice(rs.getDouble("price"));
                item.setQuantity(rs.getInt("quantity"));
                item.setIsbn(rs.getString("isbn"));
                item.setPublisher(rs.getString("publisher"));
                items.add(item);
                System.out.println("Loaded item: " + item.getItemCode() + " - " + item.getItemName());
            }
            
        } catch (SQLException e) {
            System.out.println("SQL Error in getAllItems: " + e.getMessage());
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
        
        System.out.println("Total items loaded: " + items.size());
        return items;
    }
    
    private List<Item> searchItems(String searchTerm) {
        List<Item> items = new ArrayList<>();
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        
        try {
            conn = Database.getConnection();
            String sql = "SELECT * FROM items WHERE item_id LIKE ? OR title LIKE ? ORDER BY item_id";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, "%" + searchTerm + "%");
            stmt.setString(2, "%" + searchTerm + "%");
            rs = stmt.executeQuery();
            
            while (rs.next()) {
                Item item = new Item();
                item.setItemCode(rs.getString("item_id"));
                item.setItemName(rs.getString("title"));
                item.setAuthor(rs.getString("author"));
                item.setCategory(rs.getString("category"));
                item.setPrice(rs.getDouble("price"));
                item.setQuantity(rs.getInt("quantity"));
                item.setIsbn(rs.getString("isbn"));
                item.setPublisher(rs.getString("publisher"));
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
    
    private void deleteItem(String itemCode) {
        Connection conn = null;
        PreparedStatement stmt = null;
        
        try {
            conn = Database.getConnection();
            String sql = "DELETE FROM items WHERE item_id = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, itemCode);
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