package product;

import javax.servlet.http.HttpSession;

/**
 * Limitation simple des tentatives de connexion par session.
 * Cinq échecs consécutifs bloquent la tentative pendant quinze minutes.
 */
public final class LoginThrottle {

    public static final int MAX_ATTEMPTS = 5;
    public static final long WINDOW_SECONDS = 15 * 60;

    private static final String ATTEMPTS = "login_failures";
    private static final String FIRST_FAILURE = "login_first_failure";

    private LoginThrottle() {
    }

    public static boolean isBlocked(HttpSession session) {
        if (session == null) {
            return false;
        }
        Integer attempts = (Integer) session.getAttribute(ATTEMPTS);
        Long first = (Long) session.getAttribute(FIRST_FAILURE);
        if (attempts == null || first == null) {
            return false;
        }
        long now = System.currentTimeMillis() / 1000L;
        if (now - first > WINDOW_SECONDS) {
            reset(session);
            return false;
        }
        return attempts >= MAX_ATTEMPTS;
    }

    public static void recordFailure(HttpSession session) {
        if (session == null) {
            return;
        }
        long now = System.currentTimeMillis() / 1000L;
        Long first = (Long) session.getAttribute(FIRST_FAILURE);
        Integer attempts = (Integer) session.getAttribute(ATTEMPTS);
        if (first == null || attempts == null || now - first > WINDOW_SECONDS) {
            session.setAttribute(FIRST_FAILURE, now);
            session.setAttribute(ATTEMPTS, 1);
        } else {
            session.setAttribute(ATTEMPTS, attempts + 1);
        }
    }

    public static void reset(HttpSession session) {
        if (session == null) {
            return;
        }
        session.removeAttribute(ATTEMPTS);
        session.removeAttribute(FIRST_FAILURE);
    }
}
