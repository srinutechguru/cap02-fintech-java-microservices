package com.srinutechguru.fintech;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/api/payments/status")
public class PaymentStatusServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String env = System.getenv().getOrDefault("APP_ENV", "dev");
        resp.setContentType("application/json");
        resp.setCharacterEncoding("UTF-8");
        resp.setStatus(HttpServletResponse.SC_OK);
        resp.getWriter().write(
            "{\"gateway\":\"ACTIVE\",\"environment\":\"" + env + "\",\"currency\":\"INR\",\"owner\":\"SrinuTechGuru\"}"
        );
    }
}
