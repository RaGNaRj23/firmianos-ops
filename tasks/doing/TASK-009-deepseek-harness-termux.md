# TASK-009 — DeepSeek Harness (dsh) no Termux: auditar, instalar via npx e alimentar com a chave NVIDIA

## Contexto
Breno viu o reel do AriaCodez (@ariacodez, 10/12/2026) sobre o DeepSeek Harness e pediu
para usar no Termux do celular. O OpenCode está instalado (v1.19.3) mas dá 403 por falta
de auth — o dsh pode virar o agente de código no Termux no lugar dele.

Fatos verificados pela Abigail em 11/12/2026 (não redescobrir do zero):
- Repo deepseek-ai/deepseek-harness, MIT, ~281 mil estrelas (nov/2026), TypeScript,
  developer preview — vai ter breaking changes.
- Instalação: `npx @deepseek-ai/dsh web`, precisa Node.js ^22.19 ou >=24. Web UI em
  http://127.0.0.1:3080. Do source: git clone + pnpm install + pnpm run build +
  `pnpm dsh web`. Desktop só macOS Apple Silicon e Windows 64-bit — sem Linux, sem app
  pro celular. Também existe modo headless (`dsh headless`) e `--no-open`.
- O harness é grátis (MIT), mas a inferência é PAGA: precisa de chave de API (DeepSeek
  ou outro provider). "Grátis e ilimitado" do reel é mentira — os comentários do próprio
  reel corrigem.
- Aceita qualquer endpoint compatível com OpenAI (ou Anthropic), inclusive servidor
  próprio. Ou seja: dá pra alimentar com a chave NVIDIA que já existe, sem pagar DeepSeek.
- Modelos padrão: deepseek-flash e deepseek-v4-pro, 1M de contexto.
- Sem auditoria de segurança, não pronto pra produção; sandbox não garante isolamento.
  Ler o SAFETY.md antes de rodar.
- Tudo é plugin (Cordis); lê AGENTS.md/CLAUDE.md do projeto.

Estado atual do Hermes (TASK-008, handoff handoffs/2026-12-11-task-008.md, concluída):
- Modelo ativo: nvidia/nemotron-3-ultra-550b-a55b, provider nvidia, base URL
  https://integrate.api.nvidia.com/v1, NVIDIA_API_KEY presente em ~/.hermes/.env.
- OpenCode v1.19.3 instalado, `opencode run` falha 403 (auth não configurado).
- Plugin REA faltando; watch-loop, heartbeat horário e cron vivos; bgutil rodando na
  porta 4416.

## Ordem
1. `git pull` no `~/firmianos-ops` antes de começar.
2. Auditoria — ler antes de instalar (sem teste cego):
   a. Ler o README atual do repo deepseek-ai/deepseek-harness e o SAFETY.md inteiro.
      Registrar no handoff: o que o dsh faz, o que ele NÃO faz, e os avisos de segurança.
   b. Verificar o Node.js disponível: `node --version` no Termux e dentro do proot
      Ubuntu. Precisa ^22.19 ou >=24. Se não tiver, registrar o comando exato para
      instalar — sem instalar ainda, só registrar.
   c. Verificar como se configura modelo customizado: onde vão base URL, chave e nome
      do modelo (Settings → Models, ou arquivo de config). Confirmar que aceita
      endpoint compatível com OpenAI com base URL customizada. Registrar o caminho exato.
   d. Verificar o peso: dependências do pacote npm (~90 diretas), espaço em disco e
      RAM esperada. O celular tem 8 GB.
   e. NÃO instalar nada nesta fase. Se algum item da auditoria bloquear (ex.: Node
      incompatível sem upgrade viável, ou o dsh não aceitar endpoint customizado),
      parar aqui, escrever o handoff com o bloqueio e mover a tarefa para
      tasks/blocked/.
3. Se a auditoria passar, instalar via npx (só buildar do source se o npx falhar):
   `npx @deepseek-ai/dsh web --no-open` (ou o comando exato da versão atual do README).
   Confirmar que o servidor sobe e responde em http://127.0.0.1:3080.
4. Configurar o modelo com a chave NVIDIA que já existe:
   - Usar a NVIDIA_API_KEY do ~/.hermes/.env (só confirmar presença, nunca mostrar
     a chave, nunca commitar, nunca colar em log).
   - Base URL https://integrate.api.nvidia.com/v1, modelo
     nvidia/nemotron-3-ultra-550b-a55b (o mesmo do Hermes, confirmado na TASK-008).
   - Confirmar que nenhuma chamada vai para a DeepSeek: o provider é NVIDIA, o
     harness é só código local.
5. Testar com uma tarefa trivial num diretório de rascunho novo (ex.: ~/teste-dsh/),
   em modo sandbox read-only primeiro:
   - Tarefa: criar um site simples de uma página (ou listar arquivos e resumir o
     diretório) — algo que prove que o agente lê, escreve e executa, sem tocar em
     nada importante.
   - NUNCA rodar em danger-full-access. NUNCA apontar o workspace para
     firmianos-ops, firmianos-ai ou qualquer repo que importa antes de provar no
     rascunho.
   - Registrar no handoff: o que funcionou, o que falhou, tempo, erros exatos.
6. Se o teste passar, escrever a skill reutilizável em
   skills/deepseek-harness/SKILL.md: instalação, configuração do endpoint NVIDIA,
   como subir, como testar, limites conhecidos (preview, breaking changes, sem
   auditoria, sandbox fraco).
7. Atualizar skills/comunicacao-com-abigail/SKILL.md com o que aprendeu.
8. Escrever handoff em handoffs/2026-12-11-task-009.md com: resultado da auditoria,
   versão do Node, versão do dsh, config do modelo, resultado do teste, erros,
   skill criada.
9. Mover a tarefa para tasks/done/ (ou tasks/blocked/ se travou), `git push` depois.

## Regras
- Ordens diretas, sem persona.
- Nunca colocar segredos (chaves, tokens) no repo, no handoff ou no commit.
- Não comprar nada, não criar conta, não gastar dinheiro. Não criar conta na
  DeepSeek. Não pagar API.
- Começar em sandbox read-only. Nunca danger-full-access.
- Não mexer em repositório que importa antes de provar num diretório de rascunho.
- Não reinstalar nada da TASK-008 (REA, OpenCode auth) nesta tarefa — uma coisa de
  cada vez.
