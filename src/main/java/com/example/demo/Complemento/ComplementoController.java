package com.example.demo.Complemento;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class ComplementoController {

    private final ComplementoService service;

    public ComplementoController(ComplementoService service) {
        this.service = service;
    }

    @GetMapping("/complemento/lista")
    public String lista(Model model) {
        model.addAttribute("complementos", service.listar());
        return "complemento/lista";
    }

    @GetMapping("/complemento/nuevo")
    public String nuevo() {
        return "complemento/nuevo";
    }

    @PostMapping("/complemento/guardar")
    public String guardar(@ModelAttribute Complemento complemento) {
        service.registrar(complemento);
        return "redirect:/complemento/lista";
    }

    @GetMapping("/complemento/editar")
    public String editar(@RequestParam int id, Model model) {
        model.addAttribute("complemento", service.obtenerPorId(id));
        return "complemento/editar";
    }

    @PostMapping("/complemento/actualizar")
    public String actualizar(@ModelAttribute Complemento complemento) {
        service.actualizar(complemento);
        return "redirect:/complemento/lista";
    }

    @GetMapping("/complemento/deshabilitar")
    public String deshabilitar(@RequestParam int id, Model model) {
        model.addAttribute("complemento", service.obtenerPorId(id));
        return "complemento/deshabilitar";
    }

    @PostMapping("/complemento/deshabilitar")
    public String confirmarDeshabilitar(@RequestParam int id) {
        service.deshabilitar(id);
        return "redirect:/complemento/lista";
    }

    @GetMapping("/complemento/habilitar")
    public String habilitar(@RequestParam int id, Model model) {
        model.addAttribute("complemento", service.obtenerPorId(id));
        return "complemento/habilitar";
    }

    @PostMapping("/complemento/habilitar")
    public String confirmarHabilitar(@RequestParam int id) {
        service.habilitar(id);
        return "redirect:/complemento/lista";
    }

    @GetMapping("/complemento/eliminar")
    public String eliminar(@RequestParam int id, Model model) {
        model.addAttribute("complemento", service.obtenerPorId(id));
        return "complemento/eliminar";
    }

    @PostMapping("/complemento/eliminar")
    public String confirmarEliminar(@RequestParam int id) {
        if (service.eliminar(id)) {
            return "redirect:/complemento/lista";
        }
        return "redirect:/complemento/lista?error=asociados";
    }
}
