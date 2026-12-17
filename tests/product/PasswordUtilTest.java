package product;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import org.junit.jupiter.api.Test;

class PasswordUtilTest {

    @Test
    void hashProducesPbkdf2FormatWithUniqueSalt() {
        String first = PasswordUtil.hash("john1");
        String second = PasswordUtil.hash("john1");

        String[] parts = first.split("\\$");
        assertEquals(4, parts.length);
        assertEquals("pbkdf2", parts[0]);
        assertEquals("120000", parts[1]);
        assertNotEquals(first, second, "un sel aléatoire diffère à chaque hachage");
    }

    @Test
    void verifyAcceptsTheCorrectPassword() {
        String stored = PasswordUtil.hash("correct horse battery staple");
        assertTrue(PasswordUtil.verify("correct horse battery staple", stored));
    }

    @Test
    void verifyRejectsWrongEmptyNullAndLegacyPlaintextPasswords() {
        String stored = PasswordUtil.hash("john1");
        assertFalse(PasswordUtil.verify("john2", stored));
        assertFalse(PasswordUtil.verify("", stored));
        assertFalse(PasswordUtil.verify(null, stored));
        assertFalse(PasswordUtil.verify("john1", null));

        // Plus aucune compatibilité avec un mot de passe stocké en clair.
        assertFalse(PasswordUtil.verify("john1", "john1"));
        assertFalse(PasswordUtil.verify("pbkdf2$120000$abc$def", "pbkdf2$120000$abc$def"));
    }

    @Test
    void verifyRejectsMalformedOrWeakHashes() {
        assertFalse(PasswordUtil.verify("x", "bcrypt$10$abc$def"));
        assertFalse(PasswordUtil.verify("x", "pbkdf2$120000$abc"));
        assertFalse(PasswordUtil.verify("x", "pbkdf2$1000$c2FsdA==$aGFzaA=="));
        assertFalse(PasswordUtil.verify("x", "pbkdf2$abc$c2FsdA==$aGFzaA=="));
    }
}
