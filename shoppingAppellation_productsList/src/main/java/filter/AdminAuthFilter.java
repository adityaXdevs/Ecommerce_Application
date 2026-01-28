package filter;

import java.io.IOException;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebFilter("/admin/*")
public class AdminAuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response,
                         FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;

        HttpSession session = req.getSession(false);

        boolean loggedIn = (session != null && session.getAttribute("adminObj") != null);
        boolean loginRequest = req.getRequestURI().endsWith("login.jsp")
                            || req.getRequestURI().endsWith("AdminLoginServlet");

        if (loggedIn || loginRequest)
        {
        	System.out.println(" admin  session start ");
            chain.doFilter(request, response); // allow request
        } else
        {
            resp.sendRedirect(req.getContextPath()
                    + "/admin/login.jsp?error=Please+login+first");
        }
    }
}
