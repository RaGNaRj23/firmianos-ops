# Skill: DeepSeek Harness (dsh) no Termux

> Ferramenta: `@deepseek-ai/dsh` (npm) + provider NVIDIA Nemotron
> Instalado via: `npm install -g @deepseek-ai/dsh@0.2.3-alpha.4` com Node 24+

## Para que serve
Agent harness open-source (MIT) da DeepSeek AI para execução de tarefas de código no Termux/Ubuntu proot. Substitui o OpenCode (que dá 403 por falta de auth) usando a chave NVIDIA já existente.

## Quando usar
- Precisar de agente de código no celular (Termux/proot)
- OpenCode falhando com 403
- Tarefas de código que leem/escrevem arquivos, executam comandos
- Sandbox read-only para segurança

## Quando NÃO usar
- Precisar de Web UI completa (precisa browser/JS para auth)
- Tarefas que precisam de browser automation (computer-use, browser-use)
- Produção crítica (developer preview, breaking changes, sem auditoria de segurança)
- Sandbox como único controle de segurança (não garante isolamento)

## Pré-requisitos
- Node.js >= 24.9.0 (npm package) — no proot Ubuntu: instalar via nodesource node_24.x
- Chave NVIDIA_API_KEY em `~/.hermes/.env` (base URL: https://integrate.api.nvidia.com/v1)
- Modelo: `nvidia/nemotron-3-ultra-550b-a55b` (mesmo do Hermes)
- 8 GB RAM, ~654 pacotes npm (~500 MB disco)

## Instalação

### 1. Node 24 no proot Ubuntu
```bash
curl -fsSL https://deb.nodesource.com/setup_24.x | bash -
apt install nodejs -y
# Verificar: /usr/bin/node --version  # deve ser v24.x
```

### 2. Instalar dsh
```bash
PATH=/usr/bin:$PATH /usr/bin/npm install -g @deepseek-ai/dsh@0.2.3-alpha.4
# Verificar: PATH=/usr/bin:$PATH dsh --version  # 0.2.3-alpha.4
```

### 3. Configurar credencial NVIDIA
```bash
# Opção A: Environment variable (headless mode)
export NVIDIA_API_KEY="nvapi-..."  # do ~/.hermes/.env

# Opção B: Credentials file (para Web UI)
mkdir -p ~/.dsh
cat > ~/.dsh/.credentials.yaml << 'EOF'
version: 1
refs:
  NVIDIA_API_KEY: nvapi-...
EOF
chmod 600 ~/.dsh/.credentials.yaml
```

### 4. Patch cordis para usar NVIDIA (cordis.patch.yml no diretório do projeto)
```yaml
# Custom patch to use NVIDIA provider instead of DeepSeek
- id: llm-deepseek
  disabled: true

- id: llm-pi-ai
  config:
    providers:
      nvidia:
        displayName: NVIDIA Nemotron
        apiKeyEnv: NVIDIA_API_KEY
        api: openai-completions
        baseURL: https://integrate.api.nvidia.com/v1
        models:
          - id: nvidia/nemotron-3-ultra-550b-a55b
            contextWindow: 1000000

- id: agent-default-model
  config:
    provider: nvidia
    model: nvidia/nemotron-3-ultra-550b-a55b

- id: sandbox-policy
  inject: [headlessStartup]
  config:
    mode: !!js process.env.DSH_PERMISSION_MODE ?? 'read-only'
    workspaceRoot: !!js process.cwd()
    additionalWritableRoots: !!js ctx.headlessStartup.additionalWritableRoots
```

## Como usar

### Modo headless (recomendado para celular)
```bash
cd ~/teste-dsh
PATH=/usr/bin:$PATH NVIDIA_API_KEY="nvapi-..." dsh --profile headless --patch cordis.patch.yml "sua tarefa aqui"
```

Com JSON output:
```bash
PATH=/usr/bin:$PATH NVIDIA_API_KEY="nvapi-..." dsh --profile headless --patch cordis.patch.yml --json "listar arquivos"
```

### Modo Web UI (precisa browser para auth)
```bash
PATH=/usr/bin:$PATH dsh web --no-open
# Acessar http://127.0.0.1:3080, autenticar via token, configurar modelo em Settings -> Models
```

## Limites conhecidos
| Limite | Detalhe |
|--------|---------|
| **Developer preview** | Breaking changes frequentes, versões alpha |
| **Sem auditoria de segurança** | Não usar para código não confiável |
| **Sandbox fraco** | `read-only` limita escrita mas não isola processos |
| **Credenciais no headless** | Precisa `NVIDIA_API_KEY` como env var (credentials plugin desabilitado) |
| **Web UI auth** | Precisa browser/JS para token auth — não funciona headless |
| **Node 24 obrigatório** | Node 22 não funciona (engine requirement) |
| **ARM64** | Funciona no proot Ubuntu ARM64, Node 24 compila nativo |
| **Tamanho** | ~654 pacotes, ~500 MB, instalação ~5 min |

## Testado em
- Ubuntu proot (Termux) ARM64
- Node 24.24.0 (nodesource)
- dsh 0.2.3-alpha.4
- NVIDIA Nemotron 3 Ultra via integrate.api.nvidia.com/v1
- Sandbox `read-only` + `--patch cordis.patch.yml`

## Exemplo de teste
```bash
mkdir -p ~/teste-dsh && cd ~/teste-dsh
echo "test" > test.txt
cat > cordis.patch.yml << 'PATCH'
# (cole o patch acima)
PATCH
PATH=/usr/bin:$PATH NVIDIA_API_KEY="nvapi-..." dsh --profile headless --patch cordis.patch.yml --json "listar arquivos no diretório atual"
```

## Referências
- Repo: https://github.com/deepseek-ai/deepseek-harness
- SAFETY.md: https://github.com/deepseek-ai/deepseek-harness/blob/main/SAFETY.md
- Docs: https://deepseek-harness.github.io/deepseek-harness/
