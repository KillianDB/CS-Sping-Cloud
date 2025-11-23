package com.example.serviconotas.service;

import com.example.serviconotas.model.Nota;
import com.example.serviconotas.repository.NotaRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class NotaService {
    
    @Autowired
    private NotaRepository notaRepository;
    
    public List<Nota> findByAlunoId(Long alunoId) {
        return notaRepository.findByAlunoId(alunoId);
    }
    
    public List<Nota> findByDisciplina(String disciplina) {
        return notaRepository.findByDisciplina(disciplina);
    }
    
    public List<Nota> findByProfessorId(Long professorId) {
        return notaRepository.findByProfessorId(professorId);
    }
    
    public List<Nota> findAll() {
        return notaRepository.findAll();
    }
    
    public Nota save(Nota nota) {
        return notaRepository.save(nota);
    }
    
    public Optional<Nota> findById(Long id) {
        return notaRepository.findById(id);
    }
    
    public void deleteById(Long id) {
        notaRepository.deleteById(id);
    }
    
    public Double calcularMediaAluno(Long alunoId) {
        List<Nota> notas = notaRepository.findByAlunoId(alunoId);
        if (notas.isEmpty()) return 0.0;
        return notas.stream().mapToDouble(Nota::getValor).average().orElse(0.0);
    }
    
    public Double calcularMediaDisciplina(String disciplina) {
        List<Nota> notas = notaRepository.findByDisciplina(disciplina);
        if (notas.isEmpty()) return 0.0;
        return notas.stream().mapToDouble(Nota::getValor).average().orElse(0.0);
    }
}