-- Reservations for the wishlist. Run once in Supabase: SQL Editor > New query > Run.
-- The claims table is locked by row level security with no policies, so the public
-- anon key cannot read or write it directly. Visitors only see which items are taken
-- (the reserved view) and change data through two functions.

create table public.claims (
  item_id text primary key,
  token uuid not null,
  created_at timestamptz default now()
);
alter table public.claims enable row level security;

create view public.reserved as select item_id from public.claims;
grant select on public.reserved to anon;

create function public.reserve(p_item text, p_token uuid) returns boolean
language plpgsql security definer set search_path = public as $$
begin
  if length(p_item) > 40 then return false; end if;
  insert into claims(item_id, token) values (p_item, p_token) on conflict do nothing;
  return found;
end $$;

create function public.unreserve(p_item text, p_token uuid) returns boolean
language plpgsql security definer set search_path = public as $$
begin
  delete from claims where item_id = p_item and token = p_token;
  return found;
end $$;

grant execute on function public.reserve(text, uuid), public.unreserve(text, uuid) to anon;
