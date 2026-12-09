package br.edu.ifto.web.dao;

import br.edu.ifto.web.model.Produto;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

public class ProdutoDAO {

    public List<Produto> findAll() throws SQLException {
        String sql = "SELECT id, nome, descricao, preco, ativo FROM produto WHERE ativo = TRUE ORDER BY id";
        List<Produto> lista = new ArrayList<>();

        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                lista.add(mapear(rs));
            }
        }
        return lista;
    }

    public Optional<Produto> findById(Long id) throws SQLException {
        String sql = "SELECT id, nome, descricao, preco, ativo FROM produto WHERE id = ? AND ativo = TRUE";

        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setLong(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return Optional.of(mapear(rs));
                }
            }
        }
        return Optional.empty();
    }

    private Produto mapear(ResultSet rs) throws SQLException {
        Produto p = new Produto(rs.getLong("id"), rs.getString("nome"),
                rs.getString("descricao"), rs.getBigDecimal("preco"));
        p.setAtivo(rs.getBoolean("ativo"));
        return p;
    }
}