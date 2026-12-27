# Passaporte N2

## Supabase (projeto novo, separado dos motards)
1. Criar o projeto em supabase.com (região europeia).
2. SQL Editor: colar e correr `supabase.sql`.
3. Authentication > Providers: Email ativo com "Confirm email". "Anonymous sign-ins" desligado.
4. Authentication > Users > Add user (o seu email e password).
5. SQL Editor:
   `insert into admins(user_id) select id from auth.users where email='O-SEU-EMAIL';`
   Para um município, juntar o número do concelho (1 = Chaves ... 35 = Faro):
   `insert into admins(user_id,concelho) select id,21 from auth.users where email='EMAIL';`
6. Copiar o URL do projeto e a chave anon para `config.js`.

## GitHub Pages
1. Criar um repositório e carregar todos os ficheiros para a raiz.
2. Settings > Pages > Deploy from a branch > main / root.
3. Abrir `https://UTILIZADOR.github.io/REPOSITORIO/landing.html`.
4. Gerar os QR só depois, neste endereço final (o QR inclui o endereço).

## Login com Google
1. console.cloud.google.com: criar projeto, configurar o ecrã de consentimento e criar um "OAuth client ID" do tipo Web.
2. Em "Authorized redirect URIs": https://SEU-PROJETO.supabase.co/auth/v1/callback
3. Supabase > Authentication > Providers > Google: colar Client ID e Client Secret (o secret fica só aqui, nunca no GitHub).
4. Supabase > Authentication > URL Configuration: em "Site URL" e "Redirect URLs" colocar https://UTILIZADOR.github.io/REPOSITORIO/index.html
5. Para uso público, configurar SMTP próprio (Authentication > Emails): o envio de origem do Supabase é muito limitado.
