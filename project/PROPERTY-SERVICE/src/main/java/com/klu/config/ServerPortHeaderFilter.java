package com.klu.config;

import java.io.IOException;

import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.Ordered;
import org.springframework.core.annotation.Order;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

/**
 * Adds X-Server-Port response header to every HTTP response so load-balanced
 * instances can be identified in Postman headers as well as JSON payloads.
 */
@Component
@Order(Ordered.HIGHEST_PRECEDENCE + 1)
public class ServerPortHeaderFilter extends OncePerRequestFilter {

    @Value("${server.port:6003}")
    private String serverPort;

    @Override
    protected void doFilterInternal(HttpServletRequest request,
                                    HttpServletResponse response,
                                    FilterChain filterChain) throws ServletException, IOException {
        response.setHeader("X-Server-Port", serverPort);
        filterChain.doFilter(request, response);
    }
}
