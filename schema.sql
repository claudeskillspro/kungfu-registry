-- OpenSkills Registry Index Schema v2
-- This schema defines the SQLite database structure for the skill index

-- Registry metadata
CREATE TABLE IF NOT EXISTS metadata (
    key TEXT PRIMARY KEY,
    value TEXT NOT NULL,
    updated_at TEXT DEFAULT (datetime('now'))
);

-- Insert default metadata
INSERT OR IGNORE INTO metadata (key, value) VALUES
    ('schema_version', '2'),
    ('registry_name', 'openskills-public'),
    ('last_rebuild', datetime('now'));

-- Skills table
CREATE TABLE IF NOT EXISTS skills (
    name TEXT PRIMARY KEY,
    version TEXT NOT NULL,
    description TEXT NOT NULL,
    author TEXT,
    license TEXT,
    checksum TEXT NOT NULL,
    download_url TEXT NOT NULL,
    downloads INTEGER DEFAULT 0,
    published_at TEXT DEFAULT (datetime('now')),
    tags TEXT,                          -- Comma-separated tags
    dependencies TEXT,                  -- Comma-separated dependencies

    -- Verification fields
    verified INTEGER DEFAULT 0,         -- 0 = unverified, 1 = verified
    verified_at TEXT,                   -- Timestamp of verification
    verified_by TEXT,                   -- Who verified (GitHub username)

    -- Source tracking
    source_repo TEXT,                   -- Source repository URL
    source_commit TEXT,                 -- Git commit hash

    -- Additional metadata
    homepage TEXT,                      -- Project homepage
    repository TEXT,                    -- Source code repository

    -- Timestamps
    created_at TEXT DEFAULT (datetime('now')),
    updated_at TEXT DEFAULT (datetime('now'))
);

-- Full-text search index
CREATE VIRTUAL TABLE IF NOT EXISTS skills_fts USING fts5(
    name,
    description,
    tags,
    author,
    content='skills',
    content_rowid='rowid'
);

-- FTS triggers for automatic sync
CREATE TRIGGER IF NOT EXISTS skills_ai AFTER INSERT ON skills BEGIN
    INSERT INTO skills_fts(rowid, name, description, tags, author)
    VALUES (new.rowid, new.name, new.description, new.tags, new.author);
END;

CREATE TRIGGER IF NOT EXISTS skills_ad AFTER DELETE ON skills BEGIN
    INSERT INTO skills_fts(skills_fts, rowid, name, description, tags, author)
    VALUES ('delete', old.rowid, old.name, old.description, old.tags, old.author);
END;

CREATE TRIGGER IF NOT EXISTS skills_au AFTER UPDATE ON skills BEGIN
    INSERT INTO skills_fts(skills_fts, rowid, name, description, tags, author)
    VALUES ('delete', old.rowid, old.name, old.description, old.tags, old.author);
    INSERT INTO skills_fts(rowid, name, description, tags, author)
    VALUES (new.rowid, new.name, new.description, new.tags, new.author);
END;

-- Indexes for common queries
CREATE INDEX IF NOT EXISTS idx_skills_verified ON skills(verified);
CREATE INDEX IF NOT EXISTS idx_skills_downloads ON skills(downloads DESC);
CREATE INDEX IF NOT EXISTS idx_skills_published ON skills(published_at DESC);
CREATE INDEX IF NOT EXISTS idx_skills_author ON skills(author);
