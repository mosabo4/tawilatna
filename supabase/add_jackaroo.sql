insert into public.games (name, category, bgg_id, year, min_players, max_players, play_minutes, max_minutes, weight, image_url, owner_id, added_by)
select 'Jackaroo (جاكارو)', 'family', 346842, 2021, 2, 4, 60, null, 2.00,
  'https://cf.geekdo-images.com/NOvUJZSKWOf3okE0MEgXOw__original/img/mFDZE2sRwkh5YLOVTjgf7nAgn30=/0x0/filters:format(png)/pic8629491.png', p.id, p.id
from (select id from public.players where name = 'مصعب') p
where not exists (select 1 from public.games g where g.bgg_id = 346842);
