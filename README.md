<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./logo/dark.svg" />
  <source media="(prefers-color-scheme: light)" srcset="./logo/light.svg" />
  <img alt="PULSE Framework" src="./logo/dark.svg" height="44" />
</picture>

<br />
<br />

**Proposta aberta de medição de engenharia de software para times na era da IA — RFC pública, buscando times para pilotar.**

[![Versão](https://img.shields.io/badge/versão-v0.1.1%20(RFC)-6366F1?style=flat-square)](./changelog.mdx)
[![Docs](https://img.shields.io/badge/docs-Mintlify-090B11?style=flat-square&logo=mintlify&logoColor=818CF8)](https://pulse-cab79c04.mintlify.site/introduction)
[![License](https://img.shields.io/github/license/lucodifier/pulse-framework?style=flat-square&color=4F46E5)](./LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-22D3EE?style=flat-square)](https://github.com/lucodifier/pulse-framework/pulls)

**[Acessar a Documentação Viva →](https://pulse-cab79c04.mintlify.site/introduction)**

</div>

---

> *"[DORA](https://dora.dev/guides/dora-metrics/) mede se você entrega rápido e com estabilidade. SPACE mede se o time está saudável. O **PULSE** mede se humanos ainda compreendem, governam e protegem o software que a IA ajuda a construir."*

---

## Por que o PULSE existe

Quando o custo de gerar código cai para quase zero, métricas de volume de *output* (linhas de código, commits, PRs abertos ou % de código gerado por IA) deixam de medir produtividade e passam a medir **velocidade de geração de dívida técnica**.

O gargalo da engenharia mudou de *escrever código* para **especificar, validar, revisar e manter a compreensão do sistema**. O **PULSE Framework** é uma documentação viva e aberta criada para dar visibilidade a esse novo gargalo — sem burocracia e sem vigilância individual.

---

## Os 5 Pilares do PULSE

O PULSE funciona como um **sistema de tensões** — os cinco pilares devem ser lidos **sempre em conjunto**:

| Letra | Pilar | O que mede | Principais sinais |
| :---: | :--- | :--- | :--- |
| **P** | **[Production Lead Time](./pillars/production-lead-time.mdx)** | Velocidade real e estabilidade pós-deploy | *Lead Time Líquido* (14 dias), Taxa de Incidentes e *MTTR Fatiado* (*MTTD* vs. *MTTR-Fix*) |
| **U** | **[Understanding](./pillars/understanding.mdx)** | Domínio intelectual humano sobre o sistema | *Bus Factor Efetivo* por módulo crítico e *Time to Understand (TTU)* |
| **L** | **[Loop Verification](./pillars/loop-verification.mdx)** | Imposto de verificação e *Loop do Vibe Coding* | *Code Churn* (14–30 dias), *Taxa de Correção Cega* e *Razão de Fadiga de Review* |
| **S** | **[Security & Quality](./pillars/security-quality.mdx)** | Superfície de ataque e saúde estrutural | *Densidade de Vulnerabilidades*, *Taxa de Escape de Segurança* e *Code Clones* |
| **E** | **[Engineering Harness](./pillars/engineering-harness.mdx)** | Força da rede de proteção automatizada | *Taxa de Captura Pré-Review* (CI) e *Spec-First Rate* (ADRs/RFCs) |

### Cláusula Anti-Militarização (Guardrails)

Para proteger o framework contra a **Lei de Goodhart**, o uso do PULSE exige 3 regras inegociáveis ([ver detalhes](./adoption/guardrails.mdx)):

1. **Sistema, não pessoa:** o PULSE mede o fluxo de engenharia da squad, nunca desempenho individual para ranking, bônus ou demissão.
2. **Tendência acima de benchmark cego:** compare o time consigo mesmo trimestre a trimestre.
3. **Leitura integrada:** nunca isole **P** (velocidade) sem **U**, **L**, **S** e **E**.

---

## Como Funciona a Documentação Viva

A especificação completa vive neste repositório em arquivos **MDX** e é publicada automaticamente com **[Mintlify](https://mintlify.com)**:

- **Fonte única da verdade:** toda evolução da métrica passa por Git (commits, PRs e releases).
- **Publicação contínua:** cada merge na branch `main` atualiza automaticamente o site oficial no Mintlify.
- **Comece em 1 semana:** siga o [Protocolo MVP](./adoption/mvp-collection.mdx) com 1 indicador prático por pilar.
- **Limitações declaradas:** a v0.1 é uma hipótese sem pilotos publicados. Os exemplos com a *Squad Checkout* usam dados fictícios. Veja as [Questões Abertas](./open-questions.mdx) e [relate seu piloto](https://github.com/lucodifier/pulse-framework/issues/new?template=relato-de-piloto.yml).

### Estrutura do Repositório

```text
pulse-framework/
├── docs.json                       # Configuração do Mintlify (tema dark, cores, navegação)
├── introduction.mdx                # Manifesto + posicionamento (DORA / SPACE / PULSE)
├── problems.mdx                    # Os 5 problemas reais que o PULSE resolve
├── open-questions.mdx              # Questões abertas e limitações conhecidas da v0.1
├── pillars/
│   ├── production-lead-time.mdx    # P — Production Lead Time
│   ├── understanding.mdx           # U — Understanding
│   ├── loop-verification.mdx       # L — Loop Verification
│   ├── security-quality.mdx        # S — Security & Quality
│   └── engineering-harness.mdx     # E — Engineering Harness
├── adoption/
│   ├── mvp-collection.mdx          # Protocolo MVP (implantação em 1 semana)
│   └── guardrails.mdx              # Cláusula Anti-Militarização (Lei de Goodhart)
├── changelog.mdx                   # Histórico de versões
├── logo/                           # Identidade visual (light.svg e dark.svg)
├── favicon.svg                     # Ícone do navegador
└── LICENSE                         # Licença do projeto
```

---

## Como Rodar e Ajustar Localmente

### Pré-requisitos

- [Node.js](https://nodejs.org/) (v18+)
- [Mintlify CLI](https://www.npmjs.com/package/mint)

### Passo a passo

```bash
# 1. Instale a CLI do Mintlify
npm i -g mint

# 2. Clone o repositório e acesse a pasta
git clone https://github.com/lucodifier/pulse-framework.git
cd pulse-framework

# 3. Inicie o preview local com live reload
mint dev
```

Abra [http://localhost:3000](http://localhost:3000) no navegador para visualizar a documentação ao vivo.

### Editando e validando

- **Editar ou criar páginas:** altere arquivos `.mdx` existentes ou crie novos em `pillars/` ou `adoption/`.
- **Atualizar o menu lateral:** registre novas páginas (sem `.mdx`) em `docs.json` dentro de `navigation.groups[].pages`.
- **Validar links antes de abrir PR:**
  ```bash
  mint broken-links
  ```

---

## Como Versionar

Seguimos **[Versionamento Semântico (SemVer)](https://semver.org/lang/pt-BR/)** para que qualquer time, artigo ou relatório possa citar exatamente qual versão da especificação PULSE está utilizando:

| Tipo | Exemplo | Quando incrementar |
| :--- | :--- | :--- |
| **MAJOR** (`X.0.0`) | `v2.0.0` | Mudanças estruturais nos pilares, fórmulas ou critérios que quebram comparabilidade direta com versões anteriores. |
| **MINOR** (`0.X.0`) | `v0.2.0` | Novos indicadores, guias de adoção, exemplos práticos ou refinamentos retrocompatíveis. |
| **PATCH** (`0.0.X`) | `v0.1.1` | Correções de texto, links, ajustes visuais ou esclarecimentos que não alteram a metodologia. |

### Fluxo de release

1. Use **[Conventional Commits](https://www.conventionalcommits.org/pt-br/)** (`feat(pillars): ...`, `docs: ...`, `fix(docs): ...`).
2. Atualize o [`changelog.mdx`](./changelog.mdx).
3. Crie uma tag anotada após o merge na `main` e publique uma Release no GitHub:
   ```bash
   git tag -a v0.1.0 -m "PULSE Framework v0.1.0 - Especificação inicial (RFC Pública)"
   git push origin v0.1.0
   ```

---

## Como Contribuir

O **PULSE Framework** é aberto para leitura, validação em campo e evolução coletiva — mantendo a governança da branch principal via revisão de Pull Requests.

1. Faça um **fork** do repositório.
2. Crie sua branch: `git checkout -b feat/minha-proposta`.
3. Faça seus ajustes e valide localmente com `mint dev` e `mint broken-links`.
4. Abra um **Pull Request** descrevendo o problema real, o contexto e o impacto na especificação.

---

## Licença

Distribuído sob a licença definida em [LICENSE](./LICENSE).
