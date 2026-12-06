-- ABOU ADAM Admin Panel: run this entire script in Supabase > SQL Editor.
create table if not exists public.projects (
  id uuid primary key default gen_random_uuid(),
  category text not null check (category in ('Cuisines 3D','Placards 3D','Bureaux 3D','Dressing 3D')),
  title text not null,
  description text not null default '',
  image_url text not null,
  storage_path text,
  dimensions text not null default '',
  material text not null default '',
  hardware text not null default '',
  finish text not null default '',
  lead_time text not null default '',
  created_at timestamptz not null default now()
);

alter table public.projects enable row level security;

drop policy if exists "Public can view projects" on public.projects;
create policy "Public can view projects"
on public.projects for select
to anon, authenticated
using (true);

drop policy if exists "Authenticated admins can add projects" on public.projects;
create policy "Authenticated admins can add projects"
on public.projects for insert
to authenticated
with check (auth.uid() is not null);

drop policy if exists "Authenticated admins can update projects" on public.projects;
create policy "Authenticated admins can update projects"
on public.projects for update
to authenticated
using (auth.uid() is not null)
with check (auth.uid() is not null);

drop policy if exists "Authenticated admins can delete projects" on public.projects;
create policy "Authenticated admins can delete projects"
on public.projects for delete
to authenticated
using (auth.uid() is not null);

insert into storage.buckets (id, name, public)
values ('abou-adam-projects', 'abou-adam-projects', true)
on conflict (id) do update set public = true;

drop policy if exists "Public can view project images" on storage.objects;
create policy "Public can view project images"
on storage.objects for select
to public
using (bucket_id = 'abou-adam-projects');

drop policy if exists "Authenticated admins can upload project images" on storage.objects;
create policy "Authenticated admins can upload project images"
on storage.objects for insert
to authenticated
with check (bucket_id = 'abou-adam-projects' and auth.uid() is not null);

drop policy if exists "Authenticated admins can update project images" on storage.objects;
create policy "Authenticated admins can update project images"
on storage.objects for update
to authenticated
using (bucket_id = 'abou-adam-projects' and auth.uid() is not null)
with check (bucket_id = 'abou-adam-projects' and auth.uid() is not null);

drop policy if exists "Authenticated admins can delete project images" on storage.objects;
create policy "Authenticated admins can delete project images"
on storage.objects for delete
to authenticated
using (bucket_id = 'abou-adam-projects' and auth.uid() is not null);
