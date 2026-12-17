package product;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.lang.reflect.Proxy;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import org.junit.jupiter.api.Test;

class CsrfTest {

    private static HttpServletRequest request(HttpSession session, String token) {
        return (HttpServletRequest) Proxy.newProxyInstance(
            CsrfTest.class.getClassLoader(),
            new Class<?>[] {HttpServletRequest.class},
            (proxy, method, args) -> {
                switch (method.getName()) {
                    case "getSession":
                        return session;
                    case "getParameter":
                        return Csrf.FIELD.equals(args[0]) ? token : null;
                    default:
                        return null;
                }
            }
        );
    }

    @Test
    void tokenIsGeneratedOnceThenStable() {
        HttpSession session = FakeSession.create();
        String token = Csrf.token(session);
        assertNotNull(token);
        assertTrue(token.length() >= 40, "jeton de 256 bits encodé en base64url");
        assertEquals(token, Csrf.token(session));
    }

    @Test
    void validRequestMustCarryTheExactToken() {
        HttpSession session = FakeSession.create();
        String token = Csrf.token(session);

        assertTrue(Csrf.isValid(request(session, token)));
        assertFalse(Csrf.isValid(request(session, token + "x")));
        assertFalse(Csrf.isValid(request(session, "")));
        assertFalse(Csrf.isValid(request(session, null)));
    }

    @Test
    void validRequestWithoutExistingSessionIsRejected() {
        assertFalse(Csrf.isValid(request(null, "anything")));
    }

    @Test
    void rotateInvalidatesThePreviousToken() {
        HttpSession session = FakeSession.create();
        String oldToken = Csrf.token(session);
        String newToken = Csrf.rotate(session);

        assertNotNull(newToken);
        assertNotEquals(oldToken, newToken);
        assertFalse(Csrf.isValid(request(session, oldToken)));
        assertTrue(Csrf.isValid(request(session, newToken)));
    }
}
