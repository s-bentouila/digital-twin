# I²OS P&ID-to-Digital-Twin — Pilot V1.0

## What is included
- FastAPI application and JSON-backed asset register
- Dual-view interface: original drawing placeholder + reconstructed asset topology
- Seed model for Airvault K6, system 4G1.ET01, sheet 13.05
- PDF page renderer for page 48
- OCR candidate extraction script with bounding boxes and confidence
- PostgreSQL reference schema

## Important engineering limitation
The seed is a **structural prototype**, not an approved engineering model. The initial relationships are tag-hierarchy placeholders. The app deliberately reports zero verified process connections. Do not use it for operation, safety, control changes, isolation planning, or maintenance execution.

## Setup
Python 3.10+ recommended.

```bash
python -m venv .venv
# Windows: .venv\Scripts\activate
# Linux/macOS: source .venv/bin/activate
pip install -r requirements.txt
```

Copy the authorized source drawing into:
`data/source/source_pid.pdf`

Render page 48:
```bash
python scripts/prepare_source.py
```

Run the application:
```bash
uvicorn app.main:app --reload
```
Open http://127.0.0.1:8000

Generate OCR candidates:
```bash
# Tesseract OCR must also be installed on the operating system
python scripts/extract_candidates.py
```

## Prototype API
- `GET /api/health`
- `GET /api/twin`
- `GET /api/assets`
- `GET /api/assets/{asset_id}`
- `GET /api/drawing`
- `PATCH /api/assets/{asset_id}/validation`

## Next engineering tasks
1. Add page-region segmentation and coordinate calibration.
2. Build tag OCR with equipment/instrument dictionaries and review UI.
3. Detect symbols using a labeled dataset from project P&IDs.
4. Trace process lines using raster/vector geometry and line-number association.
5. Create port-level connectivity; require human confirmation.
6. Import instrument index, equipment list, datasheets, loop diagrams and DCS tag export.
7. Replace JSON persistence with PostgreSQL; add Neo4j only when graph scale/query patterns justify it.
8. Add role-based access, audit trail, immutable source revision and approval workflow.

## Recommended acceptance gates
- 100% traceability for every published entity to a source drawing and location.
- No connection promoted to `validated` without reviewer approval.
- OCR accuracy measured separately for tags, symbols and line identifiers.
- Duplicate tag detection and cross-document reconciliation.
- Version comparison between drawing revisions.
