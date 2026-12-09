package br.edu.ifto.web.servlet;

import br.edu.ifto.web.dao.ProdutoDAO;
import br.edu.ifto.web.model.ItemCarrinho;
import br.edu.ifto.web.model.Produto;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

@WebServlet("/carrinho/itens")
public class CarrinhoItemServlet extends HttpServlet {

    private final ProdutoDAO produtoDAO  = new ProdutoDAO ();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idStr = request.getParameter("id");
        
        if (idStr != null && !idStr.trim().isEmpty()) {
            try {
                Long id = Long.parseLong(idStr);
                Optional<Produto> produtoOptional;
                try {
                    produtoOptional = produtoDAO.findById(id);
                } catch (SQLException e) {
                    throw new ServletException("Erro ao buscar produto", e);
                }

                if (produtoOptional.isPresent()) {
                    Produto produto = produtoOptional.get();
                    HttpSession session = request.getSession(true);

                    @SuppressWarnings("unchecked")
                    List<ItemCarrinho> carrinho = (List<ItemCarrinho>) session.getAttribute("carrinho");
                    if (carrinho == null) {
                        carrinho = new ArrayList<>();
                        session.setAttribute("carrinho", carrinho);
                    }

                    Optional<ItemCarrinho> itemExistente = carrinho.stream()
                            .filter(item -> item.getProduto().getId().equals(id))
                            .findFirst();

                    if (itemExistente.isPresent()) {
                        ItemCarrinho item = itemExistente.get();
                        item.setQuantidade(item.getQuantidade() + 1);
                    } else {
                        carrinho.add(new ItemCarrinho(produto, 1));
                    }
                }
            } catch (NumberFormatException ignored) {
            }
        }

        // Padrão Post/Redirect/Get (PRG)
        response.sendRedirect(request.getContextPath() + "/carrinho");
    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idStr = request.getParameter("id");

        if (idStr != null && !idStr.trim().isEmpty()) {
            try {
                Long id = Long.parseLong(idStr);
                HttpSession session = request.getSession(false);

                if (session != null) {
                    @SuppressWarnings("unchecked")
                    List<ItemCarrinho> carrinho = (List<ItemCarrinho>) session.getAttribute("carrinho");

                    if (carrinho != null) {
                        carrinho.removeIf(item -> item.getProduto().getId().equals(id));
                    }
                }
            } catch (NumberFormatException ignored) {
            }
        }

        response.setStatus(HttpServletResponse.SC_NO_CONTENT);
    }
}