package br.edu.ifto.web.filter;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class AutenticacaoFilter implements Filter {

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain) throws IOException, ServletException {

        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;

        HttpSession session = request.getSession(false);
        boolean autenticado = session != null && session.getAttribute("usuarioLogado") != null;

        if (autenticado) {
            chain.doFilter(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/login");
        }
    }
}
