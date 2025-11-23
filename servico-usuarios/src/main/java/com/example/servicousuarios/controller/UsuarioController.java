package com.example.servicousuarios.controller;

import com.example.servicousuarios.model.Aluno;
import com.example.servicousuarios.model.PerfilAlunoCompleto;
import com.example.servicousuarios.model.Professor;
import com.example.servicousuarios.service.UsuarioService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping
public class UsuarioController {
    
    @Autowired
    private UsuarioService usuarioService;
    
    // Alunos
    @GetMapping("/alunos/{id}/perfil-completo")
    public PerfilAlunoCompleto getPerfilAlunoCompleto(@PathVariable Long id) {
        return usuarioService.getPerfilAlunoCompleto(id);
    }
    
    @GetMapping("/alunos")
    public List<Aluno> getAllAlunos() {
        return usuarioService.findAllAlunos();
    }
    
    @GetMapping("/alunos/{id}")
    public Optional<Aluno> getAlunoById(@PathVariable Long id) {
        return usuarioService.findAlunoById(id);
    }
    
    @PostMapping("/alunos")
    public Aluno createAluno(@RequestBody Aluno aluno) {
        return usuarioService.saveAluno(aluno);
    }
    
    // Professores
    @GetMapping("/professores")
    public List<Professor> getAllProfessores() {
        return usuarioService.findAllProfessores();
    }
    
    @GetMapping("/professores/{id}")
    public Optional<Professor> getProfessorById(@PathVariable Long id) {
        return usuarioService.findProfessorById(id);
    }
    
    @PostMapping("/professores")
    public Professor createProfessor(@RequestBody Professor professor) {
        return usuarioService.saveProfessor(professor);
    }
    
    // Notas por disciplina
    @GetMapping("/notas/disciplina/{disciplina}")
    public Object getNotasPorDisciplina(@PathVariable String disciplina) {
        return usuarioService.getNotasPorDisciplina(disciplina);
    }
}