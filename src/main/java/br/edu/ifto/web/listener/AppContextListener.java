package br.edu.ifto.web.listener;

import br.edu.ifto.web.dao.ConnectionFactory;

import javax.servlet.ServletContext;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;
import java.sql.Connection;
import java.util.Date;

@WebListener
public class AppContextListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        ServletContext ctx = sce.getServletContext();

        ctx.setAttribute("inicioAplicacao", new Date());
        ctx.setAttribute("sessoesAtivas", 0);

        try (Connection con = ConnectionFactory.getConnection()) {
            ctx.log("PostgreSQL OK. Conexão válida: " + con.isValid(2));
        } catch (Exception e) {
            ctx.log("FALHA ao conectar no PostgreSQL: " + e.getMessage(), e);
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
    }
}
