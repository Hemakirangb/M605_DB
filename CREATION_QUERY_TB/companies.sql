CREATE TABLE companies (
    id           BIGINT AUTO_INCREMENT PRIMARY KEY,
    name         VARCHAR(150)  NOT NULL,
    industry     VARCHAR(100),
    website      VARCHAR(255),
    headquarters VARCHAR(150),
    size_range   VARCHAR(50), 
    description  TEXT,
    created_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_companies_name (name),
    INDEX idx_companies_industry (industry)
);
