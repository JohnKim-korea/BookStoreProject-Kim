package LibaryAdmin.admin.Config;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

import javax.servlet.jsp.JspException;
import javax.servlet.jsp.tagext.DynamicAttributes;
import javax.servlet.jsp.tagext.SimpleTagSupport;

public class myTag extends SimpleTagSupport implements DynamicAttributes{

    private Map<String, Object> attributes = new HashMap<>();

    @Override
    public void setDynamicAttribute(String uri, String key, Object value) throws JspException {
        attributes.put(key, value);
    }

    @Override
    public void doTag() throws JspException, IOException {
        String id = (String) attributes.get("id");
        if (id != null) {
        	id = transformId(id);
        }
        getJspContext().getOut().write(id);
    }

    private String transformId(String id) {
        String firstChar = id.substring(0, 1);
        String replacedPart = id.substring(1).replaceAll(".", "*");
        return firstChar + replacedPart;
    }


}
