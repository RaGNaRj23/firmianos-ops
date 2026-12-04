# Skill: ponytail

> "Lazy senior dev mode" para agentes de código. Ensina o agente a verificar o que já existe antes de escrever código novo. DietrichGebert, MIT, ~203k stars.

## Para que serve
Conjunto de skills que mudam o comportamento do agente para ser mais eficiente:
- **ponytail** (principal): Para antes de codar — busca no codebase, stdlib, docs, patterns existentes
- **ponytail-review**: Revisa diffs por bugs, segurança, carga real, edge cases
- **ponytail-audit**: Auditoria completa do repo por over-engineering, duplicação, dead code
- **ponytail-debt**: Coleta atalhos/comentários TODO/FIXME em ledger de dívida técnica
- **ponytail-gain**: Scoreboard de impacto — menos código, menos bugs, métricas
- **ponytail-help**: Referência rápida de modos, skills, comandos

## Quando usar
- Início de qualquer task de código (ponytail principal)
- Code review automatizado (ponytail-review)
- Refatoração/limpeza de repo (ponytail-audit, ponytail-debt)
- Métricas de qualidade de código (ponytail-gain)

## Quando NÃO usar
- Tasks não-código (docs, research, planejamento puro)
- Quando o agente já tem contexto completo do codebase
- Tasks urgentes onde "pensar antes" custa tempo crítico

## Instalação no Termux (via Hermes)
```bash
# Skills individuais (todas SAFE no scan)
hermes skills install skills-sh/dietrichgebert/ponytail/ponytail --yes
hermes skills install skills-sh/dietrichgebert/ponytail/ponytail-review --yes
hermes skills install skills-sh/dietrichgebert/ponytail/ponytail-audit --yes
hermes skills install skills-sh/dietrichgebert/ponytail/ponytail-debt --yes
hermes skills install skills-sh/dietrichgebert/ponytail/ponytail-gain --yes
hermes skills install skills-sh/dietrichgebert/ponytail/ponytail-help --yes
```

## Como invocar (no Hermes)
As skills carregam automaticamente na próxima sessão. Para usar na sessão atual:
```bash
# Reiniciar Hermes ou carregar skill manualmente
# No chat do Hermes, a skill fica disponível como ferramenta
```

## Exemplo de uso (conceitual)
```
Usuário: "Crie uma função de autenticação"
Hermes (com ponytail): 
1. Busca no codebase por auth existente
2. Verifica stdlib / libs do projeto
3. Lê patterns do projeto (AGENTS.md, CLAUDE.md)
4. Só então propõe código — reusando o que existe
```

## Limites no celular
- **Memória**: Skills são Markdown leve (~KB cada), sem binários
- **Bateria**: Zero impacto — só carrega prompts no contexto
- **Rede**: Só na instalação (download do GitHub via Hermes)
- **Compatibilidade**: Funciona em qualquer Hermes (não precisa Termux específico)

## O que aprendi
- Instalação via `hermes skills` é o caminho nativo (não npx)
- Skills vêm de `skills.sh` (indexado do GitHub original)
- Scan de segurança do Hermes pega supply chain, traversal, etc.
- `ponytail-help` tem warning MEDIUM de supply_chain (npm unpinned) mas é só documentação
- As skills são prompts Markdown — zero runtime, só mudam comportamento do agente

## Referências
- Repo original: https://github.com/DietrichGebert/ponytail
- Skills.sh: https://skills.sh/dietrichgebert/ponytail
- Hermes skills hub: `hermes skills search ponytail`