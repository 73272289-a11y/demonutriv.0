package com.example.demo.Complemento;

import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

@Repository
public class ComplementoRepositoryImpl implements ComplementoRepository {

    private final JdbcTemplate jdbcTemplate;

    public ComplementoRepositoryImpl(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    private final RowMapper<Complemento> complementoRowMapper = (rs, rowNum) -> {
        return new Complemento(
            rs.getInt("id"),
            rs.getString("opcion"),
            rs.getBoolean("activo")
        );
    };

    public List<Complemento> listar() {
        String query = "SELECT id, opcion, activo FROM complemento ORDER BY id";
        return jdbcTemplate.query(query, complementoRowMapper);
    }

    public List<Complemento> listarActivos() {
        String query = "SELECT id, opcion, activo FROM complemento WHERE activo = TRUE ORDER BY id";
        return jdbcTemplate.query(query, complementoRowMapper);
    }

    public Complemento obtenerPorId(int id) {
        String query = "SELECT id, opcion, activo FROM complemento WHERE id = ?";
        List<Complemento> result = jdbcTemplate.query(query, complementoRowMapper, id);
        if (result.isEmpty()) {
            return null;
        }
        return result.get(0);
    }

    public void registrar(Complemento complemento) {
        String query = "INSERT INTO complemento (opcion) VALUES (?)";
        jdbcTemplate.update(query, complemento.getOpcion());
    }

    public void actualizar(Complemento complemento) {
        String query = "UPDATE complemento SET opcion = ? WHERE id = ?";
        jdbcTemplate.update(query, complemento.getOpcion(), complemento.getId());
    }

    public void deshabilitar(int id) {
        String query = "UPDATE complemento SET activo = FALSE WHERE id = ?";
        jdbcTemplate.update(query, id);
    }

    public void habilitar(int id) {
        String query = "UPDATE complemento SET activo = TRUE WHERE id = ?";
        jdbcTemplate.update(query, id);
    }

    public boolean eliminar(int id) {
        String query = "DELETE FROM complemento WHERE id = ? "
                + "AND NOT EXISTS (SELECT 1 FROM pedido WHERE id_kit_cubiertos = ?)";
        return jdbcTemplate.update(query, id, id) > 0;
    }
}
