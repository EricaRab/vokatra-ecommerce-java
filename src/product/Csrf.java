package product;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Base64;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

/**
 * Jetons anti-CSRF stockés en session et insérés dans chaque formulaire mutable.
 *
 * Le jeton est généré à la première demande, conservé pendant la session, puis
 * renouvelé à la connexion. Toute requête POST (ou action sensible) doit fournir
 * le champ {@code _csrf} correspondant.
 */
public final class Csrf {

    public static final String FIELD = "_csrf";
    private static final String ATTR = "csrf_token";
    private static final SecureRandom RANDOM = new SecureRandom();

    private Csrf() {
    }

    public static String token(HttpSession session) {
        if (session == null) {
            throw new IllegalArgumentException("Session requise pour générer un jeton CSRF");
        }
        String token = (String) session.getAttribute(ATTR);
        if (token == null) {
            byte[] bytes = new byte[32];
            RANDOM.nextBytes(bytes);
            token = Base64.getUrlEncoder().withoutPadding().encodeToString(bytes);
            session.setAttribute(ATTR, token);
        }
        return token;
    }

    public static boolean isValid(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session == null) {
            return false;
        }
        String expected = (String) session.getAttribute(ATTR);
        String actual = request.getParameter(FIELD);
        if (expected == null || actual == null) {
            return false;
        }
        return MessageDigest.isEqual(
            expected.getBytes(StandardCharsets.UTF_8),
            actual.getBytes(StandardCharsets.UTF_8)
        );
    }

    /**
     * Renouvelle le jeton (à appeler après une connexion ou une déconnexion).
     */
    public static String rotate(HttpSession session) {
        if (session == null) {
            return null;
        }
        session.removeAttribute(ATTR);
        return token(session);
    }
}
