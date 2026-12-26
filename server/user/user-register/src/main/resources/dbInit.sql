SET TIME ZONE 'Asia/Shanghai';

-- 用户账户安全信息记录表
drop table if exists "t_user_credentials";
CREATE TABLE "t_user_credentials" (
                                      user_id bigint PRIMARY KEY,
                                      phone_number varchar(50) UNIQUE NOT NULL ,
                                      password_hash varchar(400) NOT NULL ,
                                      last_login_time timestamptz,
                                      create_time timestamptz NOT NULL DEFAULT now(),
                                      is_delete boolean NOT NULL DEFAULT false
);

create index "idx_phone" on "t_user_credentials" (phone_number);