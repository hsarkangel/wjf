# PLAN - comando curto pelo GitHub Pages + novo nome

Nome provisorio: WinJunkFix (aguardando confirmacao do Gustavo)
Comando final: irm hsarkangel.github.io/wjf | iex

## Arquivos (repo hsarkangel/junkremover -> renomear para hsarkangel/wjf)
1. JunkRemover.ps1 -> WinJunkFix.ps1 (troca nome no banner, $Script:SourceUrl, pasta de backup)
2. index.html (copia exata do WinJunkFix.ps1, e o que o GitHub Pages entrega na raiz)
3. .nojekyll (vazio, impede o GitHub de mexer no arquivo)
4. Run-JunkRemover.bat -> Run-WinJunkFix.bat
5. tests/Test-ApplyUndo.ps1 e .github/workflows/test.yml (novos nomes + teste que confere index.html == WinJunkFix.ps1)
6. README.md (novo nome e comando curto)
7. Guia (Claude Doc): Passo 9 com o novo nome e o comando curto
8. Repo privado windows-junk-remover: mesmas trocas do script

## Casos extremos
- Pages so funciona com o repo publico (voce precisa tornar publico).
- hsarkangel.github.io/wjf redireciona para /wjf/; o irm segue o redirecionamento.
- Pasta de backup antiga (WindowsJunkRemover): o -Undo vai procurar nas duas pastas, para nao perder backups ja feitos.
- Pages leva alguns minutos para publicar depois de ativado.

## Reversao
- Renomear o repo de volta para junkremover (GitHub redireciona o nome antigo).
- git revert do commit da troca de nome.
- Desativar Pages em Settings > Pages.

## Verificacao
- CI no Windows: lint, dry run, presets, quick-start, apply/undo, index.html identico ao .ps1.
- Depois de publico: baixar hsarkangel.github.io/wjf e comparar com o arquivo do repo.
