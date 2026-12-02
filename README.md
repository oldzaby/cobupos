# COBU ERP

Aplicação de ponto de venda para Costa's Burgers, instalável como PWA e utilizável offline depois do primeiro carregamento.

- **Abrir a aplicação:** https://oldzaby.github.io/cobupos/
- **Instruções de utilização:** [LEIA-ME.md](LEIA-ME.md)

Os dados ficam no aparelho (estado operacional no armazenamento local e histórico completo de vendas em IndexedDB) e podem sincronizar pela internet através do Supabase, com autenticação do dono, alteração e recuperação da palavra-passe e políticas RLS; cada pessoa continua a usar o PIN COBU local. Para sincronizar apenas na rede local, usa o executável Windows distribuído separadamente.

O histórico completo de vendas da PWA é arquivado localmente e na cloud. Antes de usar esta funcionalidade, executa `supabase/sales-history.sql` no SQL Editor do projeto Supabase. A pesquisa fica em **Relatórios → Histórico de vendas**. A sincronização do executável Windows não está incluída nesta atualização.
