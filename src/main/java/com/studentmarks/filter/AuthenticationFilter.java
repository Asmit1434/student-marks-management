package com.studentmarks.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebFilter("/*")
public class AuthenticationFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;

        String loginURI = httpRequest.getContextPath() + "/login";
        String staticURI = httpRequest.getContextPath() + "/css/";
        String jsURI = httpRequest.getContextPath() + "/js/";

        boolean isLoggedIn = false;
        HttpSession existingSession = httpRequest.getSession(false);
        if (existingSession != null && existingSession.getAttribute("user") != null) {
            isLoggedIn = true;
        }
        boolean isLoginRequest = httpRequest.getRequestURI().equals(loginURI);
        boolean isStaticResource = httpRequest.getRequestURI().startsWith(staticURI) ||
                httpRequest.getRequestURI().startsWith(jsURI);

        if (isLoggedIn || isLoginRequest || isStaticResource) {
            chain.doFilter(request, response);
        } else {
            httpResponse.sendRedirect(loginURI);
        }
    }

    @Override
    public void destroy() {
    }
}
