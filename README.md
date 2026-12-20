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
- **Curso:** Engenharia de Software
- **Turma:** ESNB
- **Faculdade:** UNIFAN

## Estrutura do projeto

```text
Quiz/
|-- src/
|   |-- Main.java
|   `-- Questao.java
|-- .gitignore
|-- Quiz.iml
`-- README.md
```

`Main.java` monta a lista de questões, conduz o quiz e calcula o resultado. `Questao.java` guarda os dados de cada pergunta, exibe as alternativas e valida a resposta.

## Como executar pelo terminal

Com o JDK instalado, abra o terminal na pasta do projeto e execute:

```powershell
javac -encoding UTF-8 -d out src/*.java
java -cp out Main
```

Também é possível abrir o projeto no IntelliJ IDEA e executar o método `main` de `src/Main.java`.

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

## Roteiro de apresentação (1 minuto)

1. **Problema:** revisar conceitos básicos de Java de um jeito rápido, sem interface gráfica.
2. **Cena:** o console mostra a identificação, depois as 15 questões uma a uma, cada uma com alternativas de A a E.
3. **Leitura:** cada resposta recebe retorno na hora — certa, ou errada com a letra correta — e o fim mostra acertos, aproveitamento e uma mensagem pelo desempenho.
4. **Limite honesto:** as perguntas vivem no código e vêm sempre na mesma ordem; é um exercício de disciplina, não uma plataforma de provas.

## Como funciona por dentro

- `Main.criarQuestoes()` monta as 15 questões com um método auxiliar `nova(...)`, que preenche pergunta, alternativas e gabarito sem repetir código 15 vezes.
- `Questao.leiaResposta()` só aceita A, B, C, D ou E (maiúscula ou minúscula); qualquer outra entrada mostra "Resposta inválida!" e pede de novo, sem avançar a questão.
- `Questao.isCorreta()` compara sem diferenciar maiúsculas e já avisa na hora se acertou ou qual era a letra certa.
- A mensagem final muda pela faixa de aproveitamento: 100% (gabaritou), 70% ou mais (boa base), 50% ou mais (na média) e abaixo disso (revisar mais) — conferido em `Main.mensagemFinal()`.
- A porcentagem é formatada em pt-BR com duas casas decimais, por isso o resultado sai como `100,00%`, com vírgula.

## Limites conhecidos

- Ordem fixa das questões: não embaralha perguntas nem alternativas.
- Sem cronômetro, sem salvar resultado e sem banco de questões externo — trocar uma pergunta é editar `Main.java` e recompilar.
- Roda só no console; não há interface gráfica nem versão web.

## Perguntas frequentes

- **Preciso instalar alguma coisa?** Só o JDK. Não há biblioteca externa: é Java puro, compilando `src/*.java` e rodando a classe `Main`.
- **Posso responder com letra minúscula?** Pode. A validação aceita maiúsculas e minúsculas de A a E.
- **E se eu digitar outra letra ou um número?** O quiz mostra "Resposta inválida!" e pede a resposta de novo, sem avançar a questão e sem contar erro.
- **Consigo trocar as perguntas?** Sim, editando a lista em `Main.criarQuestoes()` e recompilando. Não há arquivo externo de questões.
- **O resultado fica salvo?** Não. Acertos e aproveitamento aparecem só no console ao final; fechar o terminal apaga a partida.
- **Funciona com leitor de tela?** É texto puro no console, sem cor nem desenho: um leitor de tela que lê o terminal consegue acompanhar pergunta, alternativas e retorno. Limite honesto: não foi testado com usuário de leitor de tela, e a experiência depende do terminal usado.
- **Posso digitar com espaço antes da letra?** Pode. A leitura usa `Scanner.next()` em `Questao.leiaResposta()`, que ignora espaços e lê só a letra digitada.
- **E se eu digitar duas letras juntas, tipo `AB`?** Conta como resposta inválida e o quiz pede de novo, porque a validação compara a entrada inteira com A, B, C, D ou E. Digite uma letra por vez e aperte Enter.
- **Posso pular uma questão ou voltar pra anterior?** Não. O laço em `Main.main()` anda questão a questão, na ordem, e `Questao.leiaResposta()` só libera a próxima depois de uma letra válida de A a E — não há comando de pular, voltar ou trocar uma resposta já dada.
- **E se eu fechar o terminal no meio?** A partida se perde: nada é salvo durante o quiz, então rodar de novo começa da questão 1, com os acertos zerados.
- **Consigo saber em que questão estou?** Sim. No começo o quiz anuncia quantas questões são, e antes de cada pergunta mostra "Questão N de 15" (`Main.main()`), então dá para acompanhar o progresso sem contar nos dedos.
- **Quanto vale cada questão?** Todas valem o mesmo: o aproveitamento é `acertos × 100 ÷ total de questões` (`Main.main()`), então com 15 questões cada acerto soma cerca de 6,67 pontos percentuais. Não há questão com peso maior nem desconto por erro.
- **Posso passar algum parâmetro ao executar?** Não faz efeito: `main` ignora os argumentos da linha de comando e sempre roda as mesmas 15 questões, na mesma ordem.
