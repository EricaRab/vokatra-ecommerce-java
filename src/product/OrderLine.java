package product;

/**
 * Ligne de commande validée, enrichie du nom du produit et des informations
 * de livraison / paiement.
 */
public class OrderLine {

    private final int idKart;
    private final int productId;
    private final String productName;
    private final int quantity;
    private final float productPrice;
    private final float totalPrice;
    private final String orderDate;
    private final String deliveryAddress;
    private final String deliveryDate;
    private final String paymentMethod;
    private final String paymentReference;
    private final String paymentStatus;

    public OrderLine(int idKart, int productId, String productName, int quantity,
                     float productPrice, float totalPrice, String orderDate,
                     String deliveryAddress, String deliveryDate, String paymentMethod,
                     String paymentReference, String paymentStatus) {
        this.idKart = idKart;
        this.productId = productId;
        this.productName = productName;
        this.quantity = quantity;
        this.productPrice = productPrice;
        this.totalPrice = totalPrice;
        this.orderDate = orderDate;
        this.deliveryAddress = deliveryAddress;
        this.deliveryDate = deliveryDate;
        this.paymentMethod = paymentMethod;
        this.paymentReference = paymentReference;
        this.paymentStatus = paymentStatus;
    }

    public int getIdKart() {
        return idKart;
    }

    public int getProductId() {
        return productId;
    }

    public String getProductName() {
        return productName;
    }

    public int getQuantity() {
        return quantity;
    }

    public float getProductPrice() {
        return productPrice;
    }

    public float getTotalPrice() {
        return totalPrice;
    }

    public String getOrderDate() {
        return orderDate;
    }

    public String getDeliveryAddress() {
        return deliveryAddress;
    }

    public String getDeliveryDate() {
        return deliveryDate;
    }

    public String getPaymentMethod() {
        return paymentMethod;
    }

    public String getPaymentReference() {
        return paymentReference;
    }

    public String getPaymentStatus() {
        return paymentStatus;
    }
}
