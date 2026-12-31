Task BLACKHOLE-NUMBER-FORMS-TOOL (caveman notes).
Plan: write tools/gen_number_forms.py from task text (tabs via expand -i -t 4), check sha256.
Then add gate step in tools/gate.sh (or tools/gate.d/12-number-forms.sh if gate is joined), AGENTS.md section, CHANGELOG.md.
Run --check, lint commands from gate, commit.
