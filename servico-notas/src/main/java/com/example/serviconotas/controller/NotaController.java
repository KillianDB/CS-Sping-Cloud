package com.example.serviconotas.controller;

import com.example.serviconotas.model.Nota;
import com.example.serviconotas.service.NotaService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/notas")
public class NotaController {
    
    @Autowired
    private NotaService notaService;
    
    @GetMapping("/aluno/{alunoId}")
    public List<Nota> getNotasPorAluno(@PathVariable Long alunoId) {
        return notaService.findByAlunoId(alunoId);
    }
    
    @GetMapping("/disciplina/{disciplina}")
    public List<Nota> getNotasPorDisciplina(@PathVariable String disciplina) {
        return notaService.findByDisciplina(disciplina);
    }
    
    @GetMapping("/professor/{professorId}")
    public List<Nota> getNotasLancadasPorProfessor(@PathVariable Long professorId) {
        return notaService.findByProfessorId(professorId);
    }
    
    @GetMapping("/aluno/{alunoId}/media")
    public Double getMediaAluno(@PathVariable Long alunoId) {
        return notaService.calcularMediaAluno(alunoId);
    }
    
    @GetMapping("/disciplina/{disciplina}/media")
    public Double getMediaDisciplina(@PathVariable String disciplina) {
        return notaService.calcularMediaDisciplina(disciplina);
    }
    
    @GetMapping
    public List<Nota> getAllNotas() {
        return notaService.findAll();
    }
    
    @GetMapping("/{id}")
    public Optional<Nota> getNotaById(@PathVariable Long id) {
        return notaService.findById(id);
    }
    
    @PostMapping
    public Nota createNota(@RequestBody Nota nota) {
        return notaService.save(nota);
    }
    
    @DeleteMapping("/{id}")
    public void deleteNota(@PathVariable Long id) {
        notaService.deleteById(id);
    }
}