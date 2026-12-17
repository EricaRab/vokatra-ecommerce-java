package product;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import javax.servlet.http.HttpSession;
import org.junit.jupiter.api.Test;

class LoginThrottleTest {

    @Test
    void blocksAfterFiveConsecutiveFailures() {
        HttpSession session = FakeSession.create();
        assertFalse(LoginThrottle.isBlocked(session));

        for (int i = 1; i <= LoginThrottle.MAX_ATTEMPTS; i++) {
            LoginThrottle.recordFailure(session);
        }
        assertTrue(LoginThrottle.isBlocked(session));
    }

    @Test
    void isNotBlockedBeforeTheFifthFailure() {
        HttpSession session = FakeSession.create();
        for (int i = 1; i < LoginThrottle.MAX_ATTEMPTS; i++) {
            LoginThrottle.recordFailure(session);
            assertFalse(LoginThrottle.isBlocked(session), "échec n°" + i);
        }
    }

    @Test
    void resetClearsTheCounter() {
        HttpSession session = FakeSession.create();
        for (int i = 1; i <= LoginThrottle.MAX_ATTEMPTS; i++) {
            LoginThrottle.recordFailure(session);
        }
        assertTrue(LoginThrottle.isBlocked(session));
        LoginThrottle.reset(session);
        assertFalse(LoginThrottle.isBlocked(session));
        assertEquals(null, FakeSession.attributes(session).get("login_failures"));
    }

    @Test
    void windowExpiresAfterFifteenMinutes() {
        HttpSession session = FakeSession.create();
        for (int i = 1; i <= LoginThrottle.MAX_ATTEMPTS; i++) {
            LoginThrottle.recordFailure(session);
        }
        assertTrue(LoginThrottle.isBlocked(session));

        long old = System.currentTimeMillis() / 1000L - LoginThrottle.WINDOW_SECONDS - 5;
        FakeSession.attributes(session).put("login_first_failure", old);

        assertFalse(LoginThrottle.isBlocked(session));
        assertFalse(FakeSession.attributes(session).containsKey("login_failures"));
    }
}
