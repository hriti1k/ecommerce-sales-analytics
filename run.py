import argparse,json,sqlite3
from pathlib import Path
BASE=Path(__file__).resolve().parent

def run(check=False):
    with sqlite3.connect(':memory:') as conn:
        conn.execute('PRAGMA foreign_keys=ON')
        conn.executescript((BASE/'schema.sql').read_text(encoding='utf8'))
        for item in json.loads((BASE/'queries.json').read_text(encoding='utf8')):
            rows=[list(r) for r in conn.execute(item['sql'])]
            if check and rows!=item['expected']:raise AssertionError((item['name'],rows,item['expected']))
            print(item['name'],json.dumps(rows))
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--test',action='store_true');run(p.parse_args().test)
