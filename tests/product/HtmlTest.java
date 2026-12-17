package product;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;

import org.junit.jupiter.api.Test;

class HtmlTest {

    @Test
    void escapeHandlesNullAndHtmlSpecialCharacters() {
        assertEquals("", Html.escape(null));
        assertEquals("", Html.escape(""));
        assertEquals("Tom &amp; Jerry", Html.escape("Tom & Jerry"));
        assertEquals("&lt;b&gt;x&lt;/b&gt;", Html.escape("<b>x</b>"));
        assertEquals("&quot;quoted&quot; and &#39;single&#39;", Html.escape("\"quoted\" and 'single'"));
    }

    @Test
    void escapeNeutralisesScriptInjection() {
        String escaped = Html.escape("<script>alert('xss')</script>");
        assertFalse(escaped.contains("<script>"));
        assertFalse(escaped.contains("</script>"));
        assertEquals("&lt;script&gt;alert(&#39;xss&#39;)&lt;/script&gt;", escaped);
    }

    @Test
    void priceOmitsUnnecessaryDecimals() {
        assertEquals("2600", Html.price(2600f));
        assertEquals("0", Html.price(0f));
        assertEquals("19.90", Html.price(19.9f));
        assertEquals("2600.50", Html.price(2600.5f));
    }
}
