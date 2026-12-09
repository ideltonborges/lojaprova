package br.edu.ifto.web.listener;

import javax.servlet.ServletContext;
import javax.servlet.annotation.WebListener;
import javax.servlet.http.HttpSessionEvent;
import javax.servlet.http.HttpSessionListener;

@WebListener
public class SessaoListener implements HttpSessionListener {

    private static final Object LOCK = new Object();

    @Override
    public void sessionCreated(HttpSessionEvent se) {
        alterar(se.getSession().getServletContext(), +1);
    }

    @Override
    public void sessionDestroyed(HttpSessionEvent se) {
        alterar(se.getSession().getServletContext(), -1);
    }

    private void alterar(ServletContext ctx, int delta) {
        synchronized (LOCK) {
            Integer atual = (Integer) ctx.getAttribute("sessoesAtivas");
            int novo = Math.max(0, (atual == null ? 0 : atual) + delta);
            ctx.setAttribute("sessoesAtivas", novo);
        }
    }
}