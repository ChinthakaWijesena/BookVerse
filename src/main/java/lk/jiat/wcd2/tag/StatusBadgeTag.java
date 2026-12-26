package lk.jiat.wcd2.tag;

import jakarta.servlet.jsp.JspException;
import jakarta.servlet.jsp.JspWriter;
import jakarta.servlet.jsp.tagext.SimpleTagSupport;

import java.io.IOException;

public class StatusBadgeTag extends SimpleTagSupport {

    private String status;

    public void setStatus(String status) {
        this.status = status;
    }

    @Override
    public void doTag() throws JspException, IOException {
        JspWriter out = getJspContext().getOut();
        String color = "#6b7280";

        if ("Available".equalsIgnoreCase(status) || "Returned".equalsIgnoreCase(status)) {
            color = "#15803d";
        } else if ("Low Stock".equalsIgnoreCase(status) || "Reserved".equalsIgnoreCase(status)) {
            color = "#b45309";
        } else if ("Out of Stock".equalsIgnoreCase(status)) {
            color = "#b91c1c";
        }

        out.write("<span style=\"background:" + color + ";color:white;padding:3px 8px;border-radius:10px;font-size:12px;\">"
                + status + "</span>");
    }
}
