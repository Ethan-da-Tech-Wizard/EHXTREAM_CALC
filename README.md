<p align="center">
  <img src="assets/hero-banner.svg" alt="EHXTREAM_CALC — Scientific, Matrix & Graphing Calculator Studio" width="100%">
</p>

<p align="center">
  <a href="https://github.com/Ethan-da-Tech-Wizard/EHXTREAM_CALC/actions/workflows/ci.yml"><img src="https://github.com/Ethan-da-Tech-Wizard/EHXTREAM_CALC/actions/workflows/ci.yml/badge.svg" alt="CI"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-38bdf8.svg" alt="License: MIT"></a>
  <a href="package.json"><img src="https://img.shields.io/badge/Dependencies-Zero-34d399.svg" alt="Zero Dependencies"></a>
  <a href="dist/extreme-calculator.html"><img src="https://img.shields.io/badge/Offline-Web_App-a78bfa.svg" alt="Offline Web App"></a>
  <a href="https://github.com/Ethan-da-Tech-Wizard/EHXTREAM_CALC/releases/tag/v1.0.0"><img src="https://img.shields.io/badge/Release-v1.0.0-fbbf24.svg" alt="Release v1.0.0"></a>
</p>

<p align="center">
  <strong>A fast, dependency-free scientific, matrix, and real-time graphing calculator studio built in pure web tech.</strong><br>
  Drop it into any web app as an <code>&lt;extreme-calculator&gt;</code> Web Component, run the expression engine in Node.js, or open the single-file offline HTML studio straight from disk.
</p>

> *"I have a passion for coding with the help of AI to solve problems and to create things for fun because I can. To make that work at scale, AI agents need solid engineering foundations, deep documentation, and rigorous boundaries."*  
> — **Ethan (TWU LLC)**

---

## Why use this?

Most web calculators drag in heavy frameworks, require build pipelines, or cut corners with unsafe `eval()` calls. **EHXTREAM_CALC** gives you a complete math studio with none of the baggage:

- **Zero dependencies, zero install:** Pure ES modules and native Web Components—works offline right out of the box.
- **Safe by construction:** Parses expressions with a dedicated tokenizer and Shunting-yard evaluator—never calls `eval()` or `new Function()`.
- **Serious math built in:** Arbitrary precedence arithmetic, trig & hyperbolics (`DEG`, `RAD`, `GRAD`), factorials, combinatorics, 32-bit bitwise ops, and up to `16×16` matrix operations (`inverse`, `det`, `transpose`, `dot`, `norm`).
- **Live 3-curve graphing canvas:** Plot multiple functions side by side with a tactile keypad, function catalog modal, and calculation history.
- **Battle-tested:** Backed by **64 hermetic unit and property tests** that run in under 500ms with no browser required.

---

## Try it in 10 Seconds

Requires **Node.js 20+** (developed on Node 24) for the CLI/dev server, or **just a browser** for the standalone offline build. Zero `npm install` needed!

```sh
# 1. Clone the repository
git clone https://github.com/Ethan-da-Tech-Wizard/EHXTREAM_CALC.git
cd EHXTREAM_CALC

# 2. Launch the interactive calculator studio at http://localhost:4173
npm start
```

Or skip Node entirely—just open [`dist/extreme-calculator.html`](dist/extreme-calculator.html) directly in any modern browser for the 100% offline studio!

```sh
npm test            # run all 64 hermetic engine tests (no browser needed)
npm run build       # regenerate dist/ bundles (HTML, JS, gz, br)
```

### Use the Engine in Node.js

```js
import { evaluate, formatValue } from './engine.js';

evaluate('2+3*4');                           // 14
evaluate('sin(30)', { angle: 'deg' });       // 0.49999999999999994
evaluate('inverse([[1,2],[3,4]])');          // [[-1.9999999999999996, 0.9999999999999998], [1.4999999999999998, -0.49999999999999994]]
formatValue(evaluate('10!'));                // '3628800'
evaluate('1/0');                             // throws Error('Division by zero')
```

### Embed the Web Component in Any Page

```html
<script type="module" src="/calculator.js"></script>
<extreme-calculator storage-key="my-app-math"></extreme-calculator>
```

---

## Visual Walkthrough & Component Previews

### Embeddable Web Component & Standalone Offline Canvas
Features a tactile keyboard, function catalog modal, history pane, and real-time canvas curve tracing:

<p align="center">
  <img src="assets/calculator-live-screenshot.png" alt="Extreme Calculator — Real live browser UI, scientific keypad, and sin(x)/cos(x) graphing canvas" width="860">
</p>
<p align="center"><em>Real live browser capture running locally on <code>127.0.0.1</code> — zero runtime dependencies, zero network calls, zero <code>eval()</code>.</em></p>

```text
======================================================================
  🧮 EXTREME CALCULATOR: ZERO-DEPENDENCY SCIENTIFIC & GRAPHING ENGINE
======================================================================
f(x) = inverse([[1, 2], [3, 4]]) * [5, 6]^T
⇒ [-4, 4.5]  | det(A) = -2 | norm = 6.0208 | angle: RAD
64 Hermetic Tests Passing | Standalone Offline dist/extreme-calculator.html | Zero eval()
======================================================================
```

---

## Architecture

Designed to be dropped into any app without a framework, an account, or network calls, evaluating typed expressions safely without `eval()`.

```mermaid
flowchart TD
    subgraph Input ["User Input & Embedding"]
        ELEM["<extreme-calculator> Web Component"]
        STAND["Standalone dist/extreme-calculator.html"]
        NODE["Node.js / Headless import { evaluate }"]
    end

    subgraph Parser ["Lexical & Syntactic Analyzer (engine.js)"]
        LEX["Token Scanner (Numbers, Identifiers, Operators)"]
        SHUN["Shunting-Yard AST / RPN Builder"]
        SAN["Safe Parser Boundary (Zero eval / Zero Function)"]
        LEX --> SHUN
        SHUN --> SAN
    end

    subgraph Evaluator ["Mathematical Compute Engine"]
        ARITH["Arbitrary Precedence Arithmetic & Factorials"]
        TRIG["Angle Modes (DEG, RAD, GRAD) & Hyperbolics"]
        MAT["Matrix Engine (Up to 16x16 Inversion, Det, Product)"]
        BIT["32-bit Bitwise Engine (SHL, SHR, XOR, AND, OR)"]
        SAN --> ARITH & TRIG & MAT & BIT
    end

    subgraph Output ["Renderer & Graphing Canvas"]
        DISP["Precision Formatter (formatValue)"]
        CANV["HTML5 Canvas 3-Curve Real-Time Grapher"]
        ARITH & TRIG & MAT & BIT --> DISP
        ARITH & TRIG & MAT & BIT --> CANV
    end

    ELEM & STAND & NODE --> LEX
```

---

## Engineering Standards & Magi Bible

This project strictly adheres to the **[Magi Bible AI Coding Foundations](MAGI_BIBLE.md)**:
* **Rule 16 Comment Density ($\ge 25\%$):** Every mathematical method, Shunting-yard rule, and matrix inversion algorithm contains comprehensive rationale comments.
* **Security Invariant:** Never invokes `eval()` or `new Function()`. User expressions are strictly parsed into token streams and evaluated against a frozen whitelist of mathematical operations.
* **Hermetic Reproducibility:** 64 property and unit tests run in <500ms with zero network access.

---

## Repository Layout

| Path | Role |
| :--- | :--- |
| `engine.js`, `engine.test.js` | Expression engine and its 64-test automated suite. |
| `calculator.js`, `index.html`, `demo.css` | Web component and interactive demo page. |
| `index.d.ts`, `calculator.d.ts` | Complete TypeScript declarations. |
| `scripts/` | `build.mjs` (bundler) and `serve.mjs` (demo server). |
| `dist/` | Standalone single-file HTML and bundled JavaScript. |
| `assets/` | Vector hero banner and interactive UI preview graphics. |
| `docs/` | Project guide, per-file guide, license and dependency review. |

---

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) and the [Code of Conduct](CODE_OF_CONDUCT.md).

---

## License

MIT, see [LICENSE](LICENSE). Copyright holder: Ethan-da-Tech-Wizard.
Third-party material keeps its own terms; see the [license review](docs/LICENSE_REVIEW.md) and [dependency inventory](docs/DEPENDENCIES.csv).
