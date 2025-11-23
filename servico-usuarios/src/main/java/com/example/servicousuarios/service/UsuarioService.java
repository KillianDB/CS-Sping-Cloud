package com.example.servicousuarios.service;

import com.example.servicousuarios.client.NotaClient;
import com.example.servicousuarios.model.*;
import com.example.servicousuarios.repository.AlunoRepository;
import com.example.servicousuarios.repository.ProfessorRepository;
import com.example.servicousuarios.repository.UsuarioRepository;
import io.github.resilience4j.circuitbreaker.annotation.CircuitBreaker;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Collections;
import java.util.List;
import java.util.Optional;

@Service
public class UsuarioService {
    private static final Logger log = LoggerFactory.getLogger(UsuarioService.class);
    
    @Autowired
    private UsuarioRepository usuarioRepository;
    
    @Autowired
    private AlunoRepository alunoRepository;
    
    @Autowired
    private ProfessorRepository professorRepository;
    
    @Autowired
    private NotaClient notaClient;
    
    @CircuitBreaker(name = "servicoNotas", fallbackMethod = "fallbackGetNotas")
    public PerfilAlunoCompleto getPerfilAlunoCompleto(Long alunoId) {
        Optional<Aluno> alunoOpt = alunoRepository.findById(alunoId);
        if (alunoOpt.isEmpty()) {
            throw new RuntimeException("Aluno não encontrado");
        }
        
        Aluno aluno = alunoOpt.get();
        List<NotaDTO> notas = notaClient.getNotasPorAluno(alunoId);
        
        return new PerfilAlunoCompleto(aluno, notas);
    }
    
    public PerfilAlunoCompleto fallbackGetNotas(Long alunoId, Throwable e) {
        log.warn("Falha ao buscar notas para aluno {}. Acionando fallback. Erro: {}", 
                alunoId, e.getMessage());
        
        Optional<Aluno> alunoOpt = alunoRepository.findById(alunoId);
        if (alunoOpt.isEmpty()) {
            throw new RuntimeException("Aluno não encontrado");
        }
        
        Aluno aluno = alunoOpt.get();
        return new PerfilAlunoCompleto(aluno, Collections.emptyList());
    }
    
    public List<NotaDTO> getNotasPorDisciplina(String disciplina) {
        return notaClient.getNotasPorDisciplina(disciplina);
    }
    
    // CRUD methods
    public List<Aluno> findAllAlunos() {
        return alunoRepository.findAll();
    }
    
    public List<Professor> findAllProfessores() {
        return professorRepository.findAll();
    }
    
    public Aluno saveAluno(Aluno aluno) {
        return alunoRepository.save(aluno);
    }
    
    public Professor saveProfessor(Professor professor) {
        return professorRepository.save(professor);
    }
    
    public Optional<Aluno> findAlunoById(Long id) {
        return alunoRepository.findById(id);
    }
    
    public Optional<Professor> findProfessorById(Long id) {
        return professorRepository.findById(id);
    }
}