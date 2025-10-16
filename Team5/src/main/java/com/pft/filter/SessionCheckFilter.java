package com.pft.filter;

import java.io.IOException;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class SessionCheckFilter implements Filter {

	@Override
	public void init(FilterConfig filterConfig) {
	}

	@Override
	public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
			throws IOException, ServletException {

		HttpServletRequest req = (HttpServletRequest) request;
		HttpServletResponse res = (HttpServletResponse) response;

		String uri = req.getRequestURI();
		HttpSession session = req.getSession(false);
		boolean loggedIn = (session != null && session.getAttribute("user") != null);

		boolean isLoginRequest = uri.endsWith("login") || uri.contains("/login");
		boolean isStatic = uri.contains("/css") || uri.contains("/js") || uri.contains("/images");

		if (loggedIn || isLoginRequest || isStatic) {
			chain.doFilter(request, response); // proceed
		} else {
			res.sendRedirect(req.getContextPath() + "/login"); // redirect to login
		}
	}

	@Override
	public void destroy() {
	}
}
