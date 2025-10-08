package com.hms.security;

import java.io.IOException;
import java.util.Collections;

import javax.servlet.FilterChain;
import javax.servlet.ServletException;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.filter.OncePerRequestFilter;

import com.hms.utils.JwtUtil;

import io.jsonwebtoken.Claims;

public class JwtAuthenticationFilter extends OncePerRequestFilter {

	private static final Logger log = LogManager.getLogger(JwtAuthenticationFilter.class);

	@Override
	protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain chain)
			throws ServletException, IOException {

		String path = request.getRequestURI();
//		log.info("path : " + path);
		// For /admin and /dashboard -> take token from cookie
		if (path.contains("/adminDashboard") || path.contains("/customerDashboard") || path.contains("/bookingHistory")
				|| path.contains("/customerBookingHistory") || path.contains("/roomPage")
				|| path.contains("/booking/roomBooking")) {
			String token = getJwtFromCookies(request);
			if (token != null) {
				if (authenticateFromToken(token, request, response)) {
					chain.doFilter(request, response);
					return;
				} else {
					return; // already wrote 401 response
				}
			} else {
				response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
				response.getWriter().write("{\"error\": \"Missing JWT cookie\"}");
				System.out.println("Missing JWT cookie for " + path);
				response.sendRedirect(request.getContextPath() + "/auth/login");
				return;
			}
		}

		// For APIs -> take token from Authorization header
		String header = request.getHeader("Authorization");
		if (header != null && header.startsWith("Bearer ")) {
			String token = header.substring(7);
			if (!authenticateFromToken(token, request, response)) {
				return; // invalid token, 401 written
			}
		}
		chain.doFilter(request, response);
	}

	private boolean authenticateFromToken(String token, HttpServletRequest request, HttpServletResponse response)
			throws IOException {
		try {
			Claims claims = JwtUtil.validateToken(token);
			String email = claims.getSubject();
			String role = claims.get("role", String.class);
			Long userId = claims.get("userId", Long.class);

			request.setAttribute("role", role);
			request.setAttribute("userId", userId);
			request.setAttribute("username", claims.get("username", String.class));
			request.setAttribute("email", email);

			UsernamePasswordAuthenticationToken auth = new UsernamePasswordAuthenticationToken(email, null,
					Collections.singletonList(() -> "ROLE_" + role));
			SecurityContextHolder.getContext().setAuthentication(auth);
			return true;
		} catch (Exception e) {
			response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
			response.getWriter().write("{\"error\": \"Invalid or expired token\"}");
			System.out.println("Invalid or expired JWT token:  " + e.getMessage());
			response.sendRedirect(request.getContextPath() + "/login");
			return false;
		}
	}

	private String getJwtFromCookies(HttpServletRequest req) {
		if (req.getCookies() != null) {
			for (Cookie cookie : req.getCookies()) {
				if ("JWT-TOKEN".equals(cookie.getName())) {
					return cookie.getValue();
				}
			}
		}
		return null;
	}
}
