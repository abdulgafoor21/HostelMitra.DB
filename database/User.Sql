create table public.user (
  id uuid not null default gen_random_uuid(),
  mobile_number varchar(10) not null,
  created_at timestamp with time zone not null default now(),

  constraint users_pkey primary key (id),
  constraint users_mobile_uk unique (mobile_number),
  constraint users_mobile_chk
    check (mobile_number ~ '^[0-9]{10}$')
);
