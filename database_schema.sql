CREATE TABLE drawing (
  drawing_id TEXT PRIMARY KEY, document_number TEXT NOT NULL,
  sheet_number TEXT NOT NULL, revision TEXT, source_uri TEXT,
  checksum_sha256 TEXT, created_at TIMESTAMPTZ DEFAULT now()
);
CREATE TABLE asset (
  asset_id TEXT PRIMARY KEY, plant_id TEXT NOT NULL, system_id TEXT,
  tag TEXT NOT NULL, name TEXT, asset_type TEXT NOT NULL,
  lifecycle_state TEXT DEFAULT 'unknown',
  validation_status TEXT NOT NULL DEFAULT 'pending',
  properties JSONB NOT NULL DEFAULT '{}'
);
CREATE UNIQUE INDEX asset_tag_plant_uq ON asset(plant_id, tag);
CREATE TABLE instrument (
  instrument_id TEXT PRIMARY KEY, asset_id TEXT REFERENCES asset(asset_id),
  tag TEXT NOT NULL, function_code TEXT, measurement_type TEXT,
  dcs_address TEXT, unit TEXT, range_min DOUBLE PRECISION, range_max DOUBLE PRECISION,
  validation_status TEXT NOT NULL DEFAULT 'pending'
);
CREATE TABLE connection (
  connection_id TEXT PRIMARY KEY, from_asset_id TEXT REFERENCES asset(asset_id),
  to_asset_id TEXT REFERENCES asset(asset_id), line_tag TEXT,
  medium TEXT, flow_direction TEXT, validation_status TEXT NOT NULL DEFAULT 'pending',
  confidence DOUBLE PRECISION, evidence JSONB NOT NULL DEFAULT '{}'
);
CREATE TABLE relationship (
  relationship_id TEXT PRIMARY KEY, source_id TEXT NOT NULL, target_id TEXT NOT NULL,
  relationship_type TEXT NOT NULL, validation_status TEXT NOT NULL DEFAULT 'pending',
  confidence DOUBLE PRECISION, evidence JSONB NOT NULL DEFAULT '{}'
);
CREATE TABLE drawing_object (
  object_id TEXT PRIMARY KEY, drawing_id TEXT REFERENCES drawing(drawing_id),
  entity_id TEXT NOT NULL, page_number INTEGER NOT NULL,
  bbox JSONB NOT NULL, extraction_method TEXT, confidence DOUBLE PRECISION,
  review_status TEXT NOT NULL DEFAULT 'pending'
);
CREATE TABLE signal_mapping (
  mapping_id TEXT PRIMARY KEY, instrument_id TEXT REFERENCES instrument(instrument_id),
  dcs_address TEXT NOT NULL, source_system TEXT, data_type TEXT,
  engineering_unit TEXT, scaling JSONB, validation_status TEXT DEFAULT 'pending'
);
CREATE TABLE evidence (
  evidence_id TEXT PRIMARY KEY, drawing_id TEXT REFERENCES drawing(drawing_id),
  page_number INTEGER, bbox JSONB, evidence_type TEXT,
  extracted_text TEXT, confidence DOUBLE PRECISION, reviewer TEXT,
  validation_status TEXT DEFAULT 'pending'
);
