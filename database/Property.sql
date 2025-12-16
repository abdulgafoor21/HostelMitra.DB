create table public.property (
  id uuid not null default gen_random_uuid(),
  user_id uuid not null,

  public_code text not null,
  created_at timestamp with time zone not null default now(),

  property_name text not null,
  owner_name text not null,
  pincode char(6) not null,

  property_phone varchar(10) not null,

  constraint properties_pkey primary key (id),

  constraint properties_public_code_uk unique (public_code),

  constraint properties_user_fk
    foreign key (user_id) references public.users(id)
    on delete cascade,

  constraint properties_pincode_chk
    check (pincode ~ '^[0-9]{6}$'),

  constraint properties_property_phone_chk
    check (property_phone ~ '^[0-9]{10}$')
);
