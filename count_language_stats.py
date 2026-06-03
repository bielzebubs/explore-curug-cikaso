import os
from collections import defaultdict

root = os.path.abspath(os.path.dirname(__file__))
exclude = {'build', '.git', '.idea', '.dart_tool', '.gradle', 'Pods', '.pub-cache'}

def is_excluded(path):
    parts = path.split(os.sep)
    return any(part in exclude for part in parts)

ext_lines = defaultdict(int)
for dirpath, dirnames, filenames in os.walk(root):
    # modify dirnames in-place to skip excluded directories
    dirnames[:] = [d for d in dirnames if d not in exclude]
    for filename in filenames:
        full = os.path.join(dirpath, filename)
        rel = os.path.relpath(full, root)
        if is_excluded(rel):
            continue
        ext = os.path.splitext(filename)[1].lower() or '[none]'
        try:
            with open(full, 'r', encoding='utf-8', errors='ignore') as f:
                lines = sum(1 for _ in f)
        except Exception:
            lines = 0
        ext_lines[ext] += lines

sorted_ext = sorted(ext_lines.items(), key=lambda x: x[1], reverse=True)
for ext, lines in sorted_ext:
    print(f"{ext or '[none]'}\t{lines}")

print('---')

total = sum(ext_lines.values())
print(f"TOTAL_LINES\t{total}")
print(f"DART_LINES\t{ext_lines.get('.dart', 0)}")
if total:
    print(f"DART_PERCENT\t{ext_lines.get('.dart', 0) / total * 100:.1f}")
else:
    print('DART_PERCENT\t0.0')
