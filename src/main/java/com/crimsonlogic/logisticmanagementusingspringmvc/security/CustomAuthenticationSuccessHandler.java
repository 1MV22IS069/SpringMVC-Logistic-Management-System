package com.crimsonlogic.logisticmanagementusingspringmvc.security;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.security.core.Authentication;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.web.authentication.AuthenticationSuccessHandler;
import org.springframework.stereotype.Component;

@Component
public class CustomAuthenticationSuccessHandler implements AuthenticationSuccessHandler {

	@Override
	public void onAuthenticationSuccess(HttpServletRequest request, HttpServletResponse response,
			Authentication authentication) throws IOException, ServletException {

		for (GrantedAuthority authority : authentication.getAuthorities()) {

			String role = authority.getAuthority();

			if ("ROLE_ADMIN".equals(role)) {

				response.sendRedirect(request.getContextPath() + "/admin/dashboard");

				return;
			}

			if ("ROLE_CUSTOMER".equals(role)) {

				response.sendRedirect(request.getContextPath() + "/customer/home");

				return;
			}

			if ("ROLE_DRIVER".equals(role)) {

				response.sendRedirect(request.getContextPath() + "/driver/home");

				return;
			}
		}

		response.sendRedirect(request.getContextPath() + "/");
	}
}