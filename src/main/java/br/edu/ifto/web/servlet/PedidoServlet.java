package br.edu.ifto.web.servlet;

import br.edu.ifto.web.dao.PedidoDAO;
import br.edu.ifto.web.model.ItemCarrinho;
import br.edu.ifto.web.model.Pedido;
import br.edu.ifto.web.model.Usuario;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/pedidos")
public class PedidoServlet extends HttpServlet {

    private final PedidoDAO pedidoDAO = new PedidoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        Pedido pedido = (Pedido) session.getAttribute("pedidoConfirmado");

        if (pedido == null) {
            response.sendRedirect(request.getContextPath() + "/produtos");
            return;
        }

        session.removeAttribute("pedidoConfirmado");
        request.setAttribute("pedido", pedido);
        request.getRequestDispatcher("/WEB-INF/views/pedido-confirmado.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        Usuario usuario = (Usuario) session.getAttribute("usuarioLogado");

        @SuppressWarnings("unchecked")
        List<ItemCarrinho> carrinho = (List<ItemCarrinho>) session.getAttribute("carrinho");

        if (carrinho == null || carrinho.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/carrinho");
            return;
        }

        try {
            Pedido pedido = pedidoDAO.salvar(usuario, new ArrayList<>(carrinho));

            session.removeAttribute("carrinho");
            session.setAttribute("pedidoConfirmado", pedido);
            response.sendRedirect(request.getContextPath() + "/pedidos");

        } catch (SQLException e) {
            log("Erro ao gravar pedido", e);

            BigDecimal valorTotal = carrinho.stream()
                    .map(ItemCarrinho::getSubtotal)
                    .reduce(BigDecimal.ZERO, BigDecimal::add);

            request.setAttribute("valorTotal", valorTotal);
            request.setAttribute("erro", "Não foi possível gravar o pedido. Seu carrinho foi mantido, tente novamente.");
            request.getRequestDispatcher("/WEB-INF/views/checkout.jsp").forward(request, response);
        }
    }
}
