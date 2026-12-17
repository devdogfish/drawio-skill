# drawio-skill

The `drawio-design` Claude Code skill (from [MitchStares/drawio-design](https://github.com/MitchStares/drawio-design), MIT) plus `drawio-view`, a small command that exports `.drawio` files to SVG and opens a pan/zoom viewer.

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/devdogfish/drawio-skill/main/install.sh | bash
```

Or only the skill: `npx skills add devdogfish/drawio-skill -g`

Exports need the draw.io desktop app (`brew install --cask drawio`) and Python 3.10+.

## Use

```bash
drawio-view diagram.drawio [diagram-dark.drawio] --name my-topic
```

Writes `~/Diagrams/previews/my-topic/index.html` and opens it.
