package br.edu.ifto.web.dao;

import br.edu.ifto.web.model.ItemCarrinho;
import br.edu.ifto.web.model.Pedido;
import br.edu.ifto.web.model.Usuario;

import java.math.BigDecimal;
import java.sql.*;
import java.util.List;

public class PedidoDAO {

    public Pedido salvar(Usuario usuario, List<ItemCarrinho> itens) throws SQLException {
        BigDecimal total = itens.stream()
                .map(ItemCarrinho::getSubtotal)
                .reduce(BigDecimal.ZERO, BigDecimal::add);

        String sqlPedido = "INSERT INTO pedido (usuario_id, total) VALUES (?, ?) RETURNING id, data_hora";
        String sqlItem = "INSERT INTO pedido_item (pedido_id, produto_id, quantidade, preco_unitario) " +
                "VALUES (?, ?, ?, ?)";

        Connection con = null;
        try {
            con = ConnectionFactory.getConnection();
            con.setAutoCommit(false);

            Pedido pedido = new Pedido();
            pedido.setUsuarioId(usuario.getId());
            pedido.setTotal(total);

            try (PreparedStatement ps = con.prepareStatement(sqlPedido)) {
                ps.setLong(1, usuario.getId());
                ps.setBigDecimal(2, total);
                try (ResultSet rs = ps.executeQuery()) {
                    rs.next();
                    pedido.setId(rs.getLong("id"));
                    pedido.setDataHora(new java.util.Date(rs.getTimestamp("data_hora").getTime()));
                }
            }

            try (PreparedStatement ps = con.prepareStatement(sqlItem)) {
                for (ItemCarrinho item : itens) {
                    ps.setLong(1, pedido.getId());
                    ps.setLong(2, item.getProduto().getId());
                    ps.setInt(3, item.getQuantidade());
                    ps.setBigDecimal(4, item.getProduto().getPreco());
                    ps.addBatch();
                }
                ps.executeBatch();
            }

            con.commit();
            return pedido;

        } catch (SQLException | RuntimeException e) {
            if (con != null) {
                try {
                    con.rollback();
                } catch (SQLException ex) {
                    e.addSuppressed(ex);
                }
            }
            throw e;
        } finally {
            if (con != null) {
                try {
                    con.close();
                } catch (SQLException ignored) {
                }
            }
        }
    }
}
