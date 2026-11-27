package com.example.demo.Complemento;

import java.util.List;

import org.springframework.stereotype.Service;

@Service
public class ComplementoServiceImpl implements ComplementoService {

    private final ComplementoRepository repository;

    public ComplementoServiceImpl(ComplementoRepository repository) {
        this.repository = repository;
    }

    public List<Complemento> listar() {
        return repository.listar();
    }

    public List<Complemento> listarActivos() {
        return repository.listarActivos();
    }

    public Complemento obtenerPorId(int id) {
        return repository.obtenerPorId(id);
    }

    public void registrar(Complemento complemento) {
        repository.registrar(complemento);
    }

    public void actualizar(Complemento complemento) {
        repository.actualizar(complemento);
    }

    public void deshabilitar(int id) {
        repository.deshabilitar(id);
    }

    public void habilitar(int id) {
        repository.habilitar(id);
    }

    public boolean eliminar(int id) {
        return repository.eliminar(id);
    }
}
