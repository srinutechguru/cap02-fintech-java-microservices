<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>SrinuTechGuru — FinTech Java Payments Portal</title>
  <style>
    body { font-family: system-ui, -apple-system, sans-serif; margin: 0; padding: 2rem; background: #0f172a; color: #f8fafc; }
    .card { max-width: 720px; margin: 2rem auto; background: #1e293b; border: 1px solid #334155; border-radius: 12px; padding: 1.5rem 2rem; }
    h1 { color: #38bdf8; margin-top: 0; }
    code { background: #0f172a; padding: 0.2rem 0.45rem; border-radius: 4px; color: #4ade80; }
    a { color: #38bdf8; text-decoration: none; }
    a:hover { text-decoration: underline; }
    .badge { display: inline-block; background: #0284c7; padding: 0.2rem 0.65rem; border-radius: 999px; font-size: 0.8rem; margin-left: 0.5rem; }
  </style>
</head>
<body>
  <div class="card">
    <h1>FinTech Payments Portal <span class="badge"><%= System.getenv().getOrDefault("APP_ENV", "dev").toUpperCase() %></span></h1>
    <p><strong>Project:</strong> <code>cap02-fintech-java-microservices</code> (Java 17 WAR + Tomcat 10.1)</p>
    <ul>
      <li>Health Check: <a href="/health"><code>/health</code></a></li>
      <li>Payment Gateway Status: <a href="/api/payments/status"><code>/api/payments/status</code></a></li>
    </ul>
    <p style="color:#94a3b8;font-size:0.9rem;margin-bottom:0;">Owner: SrinuTechGuru | Deployed via Maven + Jenkins + Kustomize + ArgoCD</p>
  </div>
</body>
</html>
