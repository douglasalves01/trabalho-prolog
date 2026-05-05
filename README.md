# 📚 Relatório Técnico – Sistema Acadêmico em Prolog

## 👥 Integrantes
- Douglas Alm
- Nome 2
- Nome 3

---

## 🗓️ 1. Diário de Bordo

### 📅 20/04/2026
**Horário:** 19:00 – 21:00  
**Atividades desenvolvidas:**
- Leitura detalhada do enunciado do trabalho
- Identificação dos predicados necessários
- Definição da estrutura inicial do sistema

**Responsabilidades:**
- Douglas: análise dos requisitos
- Nome 2: estudo do funcionamento do Prolog
- Nome 3: levantamento da estrutura de dados

---

### 📅 21/04/2026
**Horário:** 20:00 – 22:30  
**Atividades desenvolvidas:**
- Implementação dos fatos básicos:
  - `curso/2`
  - `materia/3`
  - `curriculo/2`
  - `aluno/2`
  - `cursa/2`
  - `historico/2`
- Testes iniciais de carregamento do sistema

**Responsabilidades:**
- Douglas: implementação de cursos e matérias
- Nome 2: modelagem do histórico
- Nome 3: validação e testes iniciais

---

### 📅 23/04/2026
**Horário:** 19:30 – 22:00  
**Atividades desenvolvidas:**
- Implementação das regras auxiliares:
  - `aprovado/2`
  - `cumpriu_materia/2`
- Validação da lógica de aprovação com base nos exemplos do enunciado

**Responsabilidades:**
- Douglas: definição da regra de aprovação
- Nome 2: integração com histórico
- Nome 3: testes e validação

---

### 📅 24/04/2026
**Horário:** 20:00 – 23:00  
**Atividades desenvolvidas:**
- Implementação das regras principais:
  - `concluiu/2`
  - `falta/3`
- Testes com os casos fornecidos pelo enunciado

**Responsabilidades:**
- Douglas: implementação de `concluiu`
- Nome 2: implementação de `falta`
- Nome 3: execução dos testes

---

### 📅 25/04/2026
**Horário:** 18:30 – 21:30  
**Atividades desenvolvidas:**
- Implementação das regras:
  - `extra/3`
  - `jafoi/3`
- Ajustes para garantir conformidade com os resultados esperados

**Responsabilidades:**
- Douglas: implementação de `extra`
- Nome 2: implementação de `jafoi`
- Nome 3: validação dos resultados

---

### 📅 26/04/2026
**Horário:** 19:00 – 21:00  
**Atividades desenvolvidas:**
- Criação do arquivo de testes automatizados
- Revisão geral do código
- Elaboração do relatório técnico

**Responsabilidades:**
- Douglas: estruturação dos testes
- Nome 2: revisão do código
- Nome 3: documentação

---

## ⚠️ 2. Dificuldades Encontradas e Soluções Adotadas

### 2.1 Compreensão do paradigma lógico

**Dificuldade:**  
Adaptação ao paradigma de programação lógica, especialmente na utilização de regras e inferência.

**Solução:**  
- Estudo de exemplos práticos
- Execução de consultas interativas no interpretador Prolog
- Uso de predicados nativos como `member/2` e `forall/2`

---

### 2.2 Definição da regra de aprovação

**Dificuldade:**  
O enunciado não especificava explicitamente os critérios de aprovação.

**Solução:**  
Foi realizada análise dos exemplos fornecidos, permitindo inferir que:
- Nota mínima: 5.0
- Frequência mínima: 0.75

---

### 2.3 Manipulação de listas

**Dificuldade:**  
Percorrer, filtrar e transformar listas em Prolog.

**Solução:**  
Utilização de predicados apropriados:
- `member/2` para iteração
- `findall/3` para construção de listas
- `sort/2` para remoção de duplicatas

---

### 2.4 Tratamento de duplicidade no histórico

**Dificuldade:**  
Um aluno pode cursar a mesma disciplina mais de uma vez.

**Solução:**  
Uso do predicado `sort/2` para eliminar duplicações e garantir consistência nos resultados.

---

## ✅ 3. Conclusão

O desenvolvimento deste trabalho proporcionou uma compreensão aprofundada do paradigma de programação lógica, destacando suas diferenças em relação às abordagens imperativas tradicionais.

Foram aplicados conceitos fundamentais, tais como:
- definição de fatos e regras
- uso de listas
- inferência lógica
- consultas baseadas em predicados

O sistema desenvolvido atende integralmente aos requisitos propostos, sendo capaz de:
- verificar se um aluno concluiu um curso
- identificar disciplinas pendentes
- listar disciplinas extracurriculares
- calcular o percentual de conclusão de um curso

Apesar das dificuldades iniciais, especialmente relacionadas ao paradigma lógico, o grupo conseguiu implementar uma solução funcional, consistente e alinhada com os exemplos fornecidos no enunciado.

O projeto contribuiu significativamente para o desenvolvimento do raciocínio lógico e da capacidade de modelagem de problemas utilizando Prolog.

---

## 🚀 Execução do Sistema

```bash
swipl testes.pl