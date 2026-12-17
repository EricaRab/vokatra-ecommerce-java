package product;

/**
 * Petites fonctions d'échappement pour les JSP.
 */
public final class Html {

    private Html() {
    }

    public static String escape(String value) {
        if (value == null) {
            return "";
        }
        return value
            .replace("&", "&amp;")
            .replace("<", "&lt;")
            .replace(">", "&gt;")
            .replace("\"", "&quot;")
            .replace("'", "&#39;");
    }

    /**
     * Affiche un prix sans décimale inutile : 2600.0 → 2600, 2600.5 → 2600.50.
     */
    public static String price(float value) {
        if (value == Math.rint(value)) {
            return Long.toString((long) value);
        }
        return String.format(java.util.Locale.US, "%.2f", value);
    }
}
