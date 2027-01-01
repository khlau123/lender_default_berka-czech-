CREATE SCHEMA IF NOT EXISTS berka;

CREATE TABLE IF NOT EXISTS berka.district (
    district_id        INTEGER,
    district_name      TEXT,
    region             TEXT,
    inhabitants        INTEGER,
    towns_under_500    INTEGER,
    towns_500_1999     INTEGER,
    towns_2000_9999    INTEGER,
    towns_over_10000   INTEGER,
    cities             INTEGER,
    urban_ratio        NUMERIC,
    avg_salary         INTEGER,
    unemployment_1995  NUMERIC,
    unemployment_1996  NUMERIC,
    entrepreneurs_per_1000 INTEGER,
    crimes_1995        INTEGER,
    crimes_1996        INTEGER
);

CREATE TABLE IF NOT EXISTS berka.account (
    account_id  INTEGER,
    district_id INTEGER,
    frequency   TEXT,
    date        TEXT
);

CREATE TABLE IF NOT EXISTS berka.client (
    client_id    INTEGER,
    birth_number TEXT,
    district_id  INTEGER
);

CREATE TABLE IF NOT EXISTS berka.disp (
    disp_id    INTEGER,
    client_id  INTEGER,
    account_id INTEGER,
    type       TEXT
);

CREATE TABLE IF NOT EXISTS berka.loan (
    loan_id    INTEGER,
    account_id INTEGER,
    date       TEXT,
    amount     INTEGER,
    duration   INTEGER,
    payments   NUMERIC,
    status     TEXT
);

CREATE TABLE IF NOT EXISTS berka.orders (
    order_id   INTEGER,
    account_id INTEGER,
    bank_to    TEXT,
    account_to TEXT,
    amount     NUMERIC,
    k_symbol   TEXT
);

CREATE TABLE IF NOT EXISTS berka.card (
    card_id INTEGER,
    disp_id INTEGER,
    type    TEXT,
    issued  TEXT
);

CREATE TABLE IF NOT EXISTS berka.trans (
    trans_id   INTEGER,
    account_id INTEGER,
    date       TEXT,
    type       TEXT,
    operation  TEXT,
    amount     NUMERIC,
    balance    NUMERIC,
    k_symbol   TEXT,
    bank       TEXT,
    account    TEXT
);