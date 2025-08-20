public class BillItem {
    private String itemId;
    private String title;
    private int quantity;
    private double price;
    private double total;
    
    public BillItem() {
    }
    
    public BillItem(String itemId, String title, int quantity, double price, double total) {
        this.itemId = itemId;
        this.title = title;
        this.quantity = quantity;
        this.price = price;
        this.total = total;
    }
    
    public String getItemId() {
        return itemId;
    }
    
    public void setItemId(String itemId) {
        this.itemId = itemId;
    }
    
    public String getTitle() {
        return title;
    }
    
    public void setTitle(String title) {
        this.title = title;
    }
    
    public int getQuantity() {
        return quantity;
    }
    
    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }
    
    public double getPrice() {
        return price;
    }
    
    public void setPrice(double price) {
        this.price = price;
    }
    
    public double getTotal() {
        return total;
    }
    
    public void setTotal(double total) {
        this.total = total;
    }
}