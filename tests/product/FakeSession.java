package product;

import javax.servlet.http.HttpSession;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.HashMap;
import java.util.Map;

/**
 * Petite session HTTP simulée (Proxy + Map) pour tester les classes qui
 * manipulent HttpSession sans conteneur Tomcat.
 */
final class FakeSession {

    private FakeSession() {
    }

    private static final class Handler implements InvocationHandler {
        private final Map<String, Object> attributes = new HashMap<>();

        @Override
        public Object invoke(Object proxy, Method method, Object[] args) {
            switch (method.getName()) {
                case "getAttribute":
                    return attributes.get((String) args[0]);
                case "setAttribute":
                    attributes.put((String) args[0], args[1]);
                    return null;
                case "removeAttribute":
                    attributes.remove((String) args[0]);
                    return null;
                case "getId":
                    return "fake-session";
                case "toString":
                    return "FakeSession";
                case "hashCode":
                    return System.identityHashCode(proxy);
                case "equals":
                    return proxy == args[0];
                default:
                    return null;
            }
        }
    }

    static Map<String, Object> attributes(HttpSession session) {
        return ((Handler) Proxy.getInvocationHandler(session)).attributes;
    }

    static HttpSession create() {
        return (HttpSession) Proxy.newProxyInstance(
            FakeSession.class.getClassLoader(),
            new Class<?>[] {HttpSession.class},
            new Handler()
        );
    }
}
