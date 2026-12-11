-- Tic Tac Toe is live on Google Play.
update public.apps
set play_store_url = 'https://play.google.com/store/apps/details?id=com.sopa.tictoktoe'
where slug = 'tic-tac-toe';
