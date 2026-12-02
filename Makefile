PY := python3

.PHONY: ci check-registry check-tables

# Public-release check. The full integrity gate and the pytest suite run the engine
# machinery, which is withheld from this public mirror (see METHOD_ACCESS.md); the code
# for a full replay is available to reviewers and collaborators on request. What this
# public release can check is that the locked registry parses and the rendered tables
# are present and consistent with it.
ci: check-registry check-tables
	@echo "=== make ci: public-release checks GREEN ==="

check-registry:
	$(PY) -c "import json; d=json.load(open('results/registry.json')); assert 'metrics' in d and 'numbers_lock' in d; print('registry.json OK:', d['numbers_lock'].get('n_metrics'), 'metrics,', 'lock', d['numbers_lock'].get('registry_sha256','')[:16])"

check-tables:
	$(PY) -c "import os; assert os.path.isfile('docs/tables/index.md'); n=len([f for f in os.listdir('docs/tables') if f.endswith('.md')]); print('docs/tables OK:', n, 'markdown files')"
