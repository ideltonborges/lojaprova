package br.edu.ifto.web.dao;

import br.edu.ifto.web.model.Usuario;

import java.sql.*;
import java.util.Optional;

public class UsuarioDAO {

    public Optional<Usuario> autenticar(String email, String senha) throws SQLException {
        if (email == null || senha == null) {
            return Optional.empty();
        }

        String sql = "SELECT id, nome, email, ativo FROM usuario WHERE LOWER(email) = LOWER(?) AND senha = ? AND ativo = TRUE";

        try (Connection con = ConnectionFactory.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email.trim());
            ps.setString(2, senha);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Usuario u = new Usuario(rs.getLong("id"), rs.getString("nome"), rs.getString("email"), null); // senha não vai para a sessão
                    u.setAtivo(rs.getBoolean("ativo"));
                    return Optional.of(u);
                }
            }
        }
        return Optional.empty();
    }
}
