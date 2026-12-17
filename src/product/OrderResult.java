package product;

/**
 * Résultat de la validation d'une commande (succès, référence ou motif d'échec).
 */
public class OrderResult {

    private final boolean success;
    private final String reference;
    private final String message;

    public OrderResult(boolean success, String reference, String message) {
        this.success = success;
        this.reference = reference;
        this.message = message;
    }

    public boolean isSuccess() {
        return success;
    }

    public String getReference() {
        return reference;
    }

    public String getMessage() {
        return message;
    }
}
