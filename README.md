# QUIZ - Algoritmos e Linguagem de Programação II

Sistema de perguntas e respostas desenvolvido em Java para a disciplina **Algoritmos e Linguagem de Programação II**. O quiz roda no console e aborda conceitos básicos de Java.

## Requisitos da atividade

- Exibe no início o nome do aluno, do professor e da faculdade.
- Armazena 15 objetos `Questao` em uma `ArrayList` (declarada pela interface `List`).
- Apresenta cada pergunta e suas alternativas, aceitando respostas de A a E.
- Valida a entrada e aceita letras maiúsculas ou minúsculas.
- Exibe o total de acertos e a porcentagem com duas casas decimais.
- Agradece ao participante ao final.

## Identificação exibida

- **Aluno:** Luis Renato Silva Fernandes
- **Professor:** Brenno Pimenta
- **Faculdade:** UNIFAN
- **Tema:** Programação em Java

## Estrutura do projeto

```text
Quiz/
|-- src/
|   |-- Cabecalho.java
|   |-- Main.java
|   `-- Questao.java
|-- .gitignore
|-- executar.bat
|-- Quiz.iml
`-- README.md
```

`Cabecalho.java` exibe os dados de identificação. `Main.java` usa essa classe, monta a lista de questões, conduz o quiz e calcula o resultado. `Questao.java` guarda os dados de cada pergunta, exibe as alternativas e valida a resposta.

## Como executar pelo terminal

Com o JDK instalado, abra o terminal na pasta do projeto e execute:

```powershell
javac -encoding UTF-8 -d out src/*.java
java -Dfile.encoding=UTF-8 -Dstdout.encoding=UTF-8 -cp out Main
```

Também é possível abrir o projeto no IntelliJ IDEA e executar o método `main` de `src/Main.java`. No Windows, a raiz do repositório também traz o arquivo `executar.bat`.

## Exemplo do resultado final

```text
=================================
          RESULTADO FINAL
=================================
Acertos: 15 de 15
Aproveitamento: 100,00%
Perfeito! Você gabaritou o quiz.
Obrigado por participar do Quiz!
```

## Tecnologias

- Java
- `ArrayList` e `List`
- Console/Terminal

## Como funciona

1. O programa exibe o cabeçalho com aluno, professor, faculdade e tema.
2. As 15 questões são apresentadas uma a uma, cada uma com alternativas de A a E.
3. Respostas inválidas são rejeitadas e a pergunta é repetida até vir uma letra válida (maiúscula ou minúscula).
4. Ao final, o programa mostra o total de acertos, o aproveitamento em porcentagem com duas casas decimais, uma mensagem conforme o desempenho e o agradecimento ao participante.

## Conceitos praticados

- Orientação a objetos: cada pergunta é um objeto da classe `Questao`, e a identificação fica isolada em `Cabecalho`.
- Coleções: as questões são guardadas em uma `ArrayList` declarada pela interface `List`.
- Entrada e validação no console, laços de repetição e cálculo de porcentagem formatada.

## Autor

**Luis Renato Silva Fernandes** — Engenharia de Software, UNIFAN.

Projeto acadêmico desenvolvido para a disciplina de Algoritmos e Linguagem de Programação II.
