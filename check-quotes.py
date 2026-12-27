"""The pages of "Rule by rule" quote the rules: every sentence they quote has to be
in rules.txt still, or in rules.md among those left out of it."""
import glob
import re
import sys


def flat(text):
    return re.sub(r"\s+", " ", text).strip()


rules, wrong = flat(open("src/rules.txt").read() + open("src/rules.md").read()), []
for page in sorted(set(glob.glob("src/why/*.md")) - {"src/why/how-claude-reads.md"}):
    quoted = flat(" ".join(line[2:] for line in open(page) if line.startswith("> ")))
    if not quoted:
        wrong.append(f"{page}: quotes no rule")
    sentences = re.split(r"(?<=[.?]) (?=[A-Z])", quoted)
    wrong += [f"{page}: not in the rules: {s}" for s in sentences if s not in rules]
sys.exit("\n".join(wrong) or 0)
