-- Fotos públicas: cualquiera con el link puede ver y subir; nadie puede borrar ni editar desde la página.
insert into storage.buckets (id,name,public,file_size_limit,allowed_mime_types)
values ('fotos','fotos',true,52428800,array['image/jpeg','video/mp4','video/quicktime','video/webm','video/3gpp']);
create table public.fotos (
  id uuid primary key default gen_random_uuid(),
  path text not null unique check (path ~ '^[0-9a-f-]{36}\.(jpg|mp4|mov|webm|3gp)$'),
  w int not null check (w between 1 and 4000), h int not null check (h between 1 and 4000),
  poster boolean not null default false,
  created_at timestamptz not null default now());
alter table public.fotos enable row level security;
revoke all on public.fotos from anon, authenticated;
grant select, insert (path,w,h,poster) on public.fotos to anon;
create policy "ver" on public.fotos for select to anon using (true);
create policy "sumar" on public.fotos for insert to anon with check (true);
create policy "subir fotos" on storage.objects for insert to anon with check (bucket_id='fotos');
