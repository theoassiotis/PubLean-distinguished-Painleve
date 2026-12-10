"""Validate the source inventory and the Painlevé verification interfaces."""
from pathlib import Path
import argparse
import hashlib
import json
import re
import tomllib
from lean_lex import spans, token_hash, self_test

if not __debug__:
    raise SystemExit('Run Python without optimization.')
ROOT = Path(__file__).resolve().parents[1]
AXIOMS = {'propext', 'Quot.sound', 'Classical.choice'}
NAMES = {'PainleveComparator.' + n for n in
         ('theorem1_2', 'theorem1_4', 'theorem1_5', 'corollary1_8', 'theorem3_1')}

def load(path):
    return json.loads((ROOT/path).read_text())

def validate():
    self_test()
    expected = {}
    for line in (ROOT/'verification/files.sha256').read_text().splitlines():
        digest, name = line.split('  ', 1)
        assert re.fullmatch('[0-9a-f]{64}', digest)
        path = ROOT/name
        assert path.resolve().is_relative_to(ROOT) and not path.is_symlink()
        assert hashlib.sha256(path.read_bytes()).hexdigest() == digest, name
        assert name not in expected, name
        expected[name] = digest
    actual = {p.relative_to(ROOT).as_posix() for p in ROOT.rglob('*') if p.is_file()
              and not any(x in {'.lake', '.git', '__pycache__'} for x in p.relative_to(ROOT).parts)}
    assert actual == set(expected) | {'verification/files.sha256'}, sorted(actual ^ set(expected))
    assert not (ROOT/'.github').exists()
    inventory = load('verification/lean-sources.json')
    lean_files = {f for f in actual if f.endswith('.lean')}
    assert set(inventory) == lean_files
    holes = []
    imports = {}
    for rel, info in inventory.items():
        text = (ROOT/rel).read_text()
        assert token_hash(text) == info['executable_token_sha256'], rel
        assert hashlib.sha256(text.encode()).hexdigest() == info['sha256'], rel
        holes.extend((rel, value) for kind, value in spans(text)
                     if kind == 'identifier' and value in {'sorry', 'admit', 'axiom'})
        clean = ''.join(value if kind != 'comment' else '\n' * value.count('\n') + ' '
                        for kind, value in spans(text))
        imports[rel] = re.findall(
            r'(?m)^\s*(?:public\s+|private\s+)?import\s+(?:all\s+)?([A-Za-z_][\w.\']*)', clean)
    assert len(holes) == 5 and all(p == 'comparators/Challenge.lean' and w == 'sorry' for p, w in holes), holes
    source = load('verification/source.json')
    public = {p['name']:p['rev'] for p in source['external_packages']}
    roots = [ROOT] + sorted((ROOT/'vendor').iterdir())
    modules = set()
    for root in roots:
        config = tomllib.loads((root/'lakefile.toml').read_text())
        for lib in config['lean_lib']:
            src = root / lib.get('srcDir', '')
            library_roots = lib.get('roots', [lib['name']])
            for rel in inventory:
                path = ROOT/rel
                if root == ROOT and rel.startswith('vendor/'):
                    continue
                if not path.is_relative_to(src):
                    continue
                name = path.relative_to(src).as_posix()[:-5].replace('/', '.')
                if any(name == r or name.startswith(r + '.') for r in library_roots):
                    modules.add(name)
        lock = json.loads((root/'lake-manifest.json').read_text())
        by_name = {p['name'].strip('«»'):p for p in lock['packages']}
        for p in lock['packages']:
            if p['type'] == 'git':
                assert p['rev'] == public[p['name']], p
                assert p['url'].split('/')[3] in {'leanprover', 'leanprover-community'}, p
            else:
                assert p['type'] == 'path'
                target = (root/p['dir']).resolve()
                assert target.is_relative_to(ROOT/'vendor') and target.is_dir(), p
                target_cfg = tomllib.loads((target/'lakefile.toml').read_text())
                assert target_cfg['name'] == p['name'].strip('«»'), p
        for req in config.get('require', []):
            p = by_name[req['name']]
            if 'path' in req:
                assert p['type'] == 'path' and (root/req['path']).resolve() == (root/p['dir']).resolve()
            else:
                assert p['type'] == 'git' and req['rev'] == p['rev']
    external_roots = {'Mathlib', 'Lean', 'Init', 'Std', 'Batteries', 'Aesop', 'Qq',
                      'Plausible', 'ProofWidgets', 'LeanSearchClient', 'ImportGraph'}
    for rel, names in imports.items():
        for name in names:
            assert name in modules or name.split('.')[0] in external_roots, (rel, name)
    statements = load('verification/statements.json')['statements']
    assert {s['declaration'] for s in statements} == NAMES
    challenge = (ROOT/'comparators/Challenge.lean').read_text()
    solution = (ROOT/'comparators/Solution.lean').read_text()
    for s in statements:
        name = s['declaration'].split('.')[-1]
        for text in (challenge, solution):
            start = re.search(r'(?m)^theorem '+name+r'\b', text).start()
            end = text.index(':= by', start)
            assert token_hash(text[start:end].rstrip()) == s['signature_token_sha256']
    for filename in ('comparator.json', 'comparator-lean.json'):
        cfg = load('comparators/'+filename)
        assert set(cfg['theorem_names']) == NAMES and set(cfg['permitted_axioms']) == AXIOMS
        assert cfg['challenge_module'] == 'Challenge' and cfg['solution_module'] == 'Solution'
        assert not cfg['definition_names']
    print(f'Payload hashes checked: {len(expected)} files.')
    print(f'Lean token contracts checked: {len(inventory)} files.')
    print('Pinned public dependencies, local companion paths, five exact headers and challenge placeholders checked.')

def check_axioms(path):
    rows = re.findall(r"^'([^']+)' depends on axioms:\s*\[([^\]]*)\]", Path(path).read_text(), re.M)
    reports = {name: {x.strip() for x in raw.split(',') if x.strip()} for name, raw in rows}
    assert NAMES <= reports.keys(), sorted(NAMES - reports.keys())
    assert all(value <= AXIOMS for value in reports.values()), reports
    print('Five solution axiom reports use only permitted axioms.')

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--axiom-log', type=Path)
    args = parser.parse_args()
    if args.axiom_log:
        check_axioms(args.axiom_log)
    else:
        validate()
