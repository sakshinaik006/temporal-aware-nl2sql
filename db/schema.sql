-- Access control is out of scope for now and will be added later.

-- Holds the LGD district reference list.
CREATE TABLE districts (
    lgd_district_code BIGINT PRIMARY KEY,
    state_code BIGINT NOT NULL,
    district_name TEXT NOT NULL,
    state_name TEXT NOT NULL
);

-- Holds monthly beneficiary totals and demographic aggregates by scheme and district.
CREATE TABLE beneficiaries (
    lgd_district_code BIGINT NOT NULL REFERENCES districts (lgd_district_code),
    scheme_code TEXT NOT NULL,
    month_start DATE NOT NULL,
    total_beneficiaries BIGINT NOT NULL,
    total_aadhar BIGINT NOT NULL,
    total_mobileno BIGINT NOT NULL,
    total_gen BIGINT NOT NULL,
    total_obc BIGINT NOT NULL,
    total_sc BIGINT NOT NULL,
    total_st BIGINT NOT NULL,
    PRIMARY KEY (lgd_district_code, scheme_code, month_start)
);

-- Holds the identity and title of each policy rule.
CREATE TABLE rules (
    rule_id TEXT PRIMARY KEY,
    title TEXT NOT NULL
);

-- Holds effective-dated versions of policy rules; effective_to is an exclusive boundary.
CREATE TABLE rule_versions (
    rule_id TEXT NOT NULL REFERENCES rules (rule_id),
    version INTEGER NOT NULL,
    effective_from DATE NOT NULL,
    effective_to DATE,
    body TEXT NOT NULL,
    PRIMARY KEY (rule_id, version),
    CHECK (effective_to IS NULL OR effective_to > effective_from)
);

-- Holds application roles; access control is not implemented yet.
CREATE TABLE roles (
    role_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    role_name TEXT NOT NULL UNIQUE
);
