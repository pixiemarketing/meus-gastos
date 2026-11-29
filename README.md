# Meus gastos

App de controle de gastos para celular. Cada pessoa cria a própria conta e só vê os próprios lançamentos.

- **Site:** arquivos estáticos (HTML, sem build), hospedados na Vercel.
- **Dados e login:** Supabase. As regras de acesso estão em `schema.sql`.
- **Configuração:** `config.js` guarda o endereço e a chave pública do projeto Supabase.

## Como colocar no ar

1. **Supabase**: crie o projeto (região São Paulo). No *SQL Editor*, cole o conteúdo de `schema.sql` e clique em *Run*.
2. Em *Authentication > Sign In / Providers > Email*, desligue **Confirm email** e salve.
3. Copie o *Project URL* e a chave pública (*publishable* ou *anon*) para o `config.js`.
4. **GitHub**: crie um repositório e envie todos estes arquivos.
5. **Vercel**: importe o repositório (Framework Preset: *Other*) e clique em *Deploy*.
6. De volta ao Supabase, em *Authentication > URL Configuration*, coloque o endereço da Vercel em **Site URL**.

## Bom saber

- No plano grátis, o Supabase pausa o projeto depois de uma semana sem uso. Basta reativar no painel.
- Sem um servidor de e-mail próprio (SMTP), o Supabase só envia e-mails de "esqueci a senha" para quem é da equipe do projeto. Para liberar para todos, configure um SMTP grátis (por exemplo, Brevo) em *Authentication > Emails > SMTP Settings*.
- Nunca envie arquivos de backup (`.json` com lançamentos) para o GitHub.
