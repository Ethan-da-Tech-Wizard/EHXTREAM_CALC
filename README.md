# Extreme Calculator

An embeddable scientific, graphing, and polygon geometry calculator with matrix tools, 2D/3D shape solvers, custom-element UI, and standalone offline builds.

**Status:** Active calculator & geometry suite  
**Built with:** JavaScript, Web Components, Node.js (Zero runtime dependencies)

[Project guide](docs/PROJECT_GUIDE.md) · [Every file explained](docs/FILE_GUIDE.md) · [Licenses and dependencies](docs/LICENSE_REVIEW.md)

---

## The Sauce: Real-World Geometry & Polygon Engine

`EHXTREAM_CALC` includes a robust, bounded 2D/3D Geometry & Polygon Engine implementing pure, dependency-free mathematical algorithms. Even if a user's initial field sketch is rough or not to scale, the solver computes exact areas, perimeters, angles, and center-of-mass centroids.

### Real-World Applications & Workflows

#### 1. Architectural Floor Plans & Irregular Rooms
When estimating materials for non-rectangular rooms (L-shaped additions, open-concept living rooms with alcoves):
- **Input Vertices**: Define perimeter corners in feet: `[[0,0], [16,0], [16,10], [10,10], [10,14], [0,14]]`.
- **Exact Area (`polygon_area`)**: Evaluates via the Shoelace / Gauss formula to exactly `200 sq ft` for hardwood/drywall estimates.
- **Baseboard Perimeter (`polygon_perimeter`)**: Computes boundary perimeter (`60 ft`) for baseboards and crown molding.
- **Centroid Balance (`polygon_centroid`)**: Yields `[7.1, 5.7]`, providing the geometric center of gravity to align recessed lighting, ceiling fans, or HVAC diffusers.

#### 2. Land Surveying & Plot Acreage
Surveyors and civil engineers can directly plug in coordinate traverses (metes and bounds):
- **Input Coordinates**: `[[0,0], [250,30], [320,180], [150,220], [40,160]]` (feet).
- **Exact Acreage**: Run `polygon_area(...) / 43560` to get precise land acreage without CAD software.
- **Fencing Perimeter**: `polygon_perimeter(...)` gives exact linear footage for boundary fences.
- **Centroid**: Finds the plot's center for building placement easements.

#### 3. CNC Machining & Bracket Fabrication
Machinists and mechanical fabricators calculating sheet stock, cutting times, and mass properties:
- **Bracket Coordinates**: `[[0,0], [120,0], [120,50], [70,50], [70,80], [0,80]]` (mm).
- **Toolpath Length**: `polygon_perimeter(...)` determines the CNC cutting contour length for laser/plasma/waterjet feed rate calculations.
- **Material Mass**: Multiply `polygon_area(...)` by plate thickness and alloy density.
- **Center of Gravity**: `polygon_centroid(...)` gives the exact suspension/mounting balance point.

#### 4. Structural Trusses & 3D Solids
- **Triangular Trusses**: `heron_area(a, b, c)` solves truss face area from measured strut lengths without needing height. `triangle_angles(a, b, c)` calculates all three interior angles in degrees or radians.
- **Storage Vessels & Tanks**: `solid_volume(cylinder, r, h)` and `solid_surface_area(cylinder, r, h)` calculate exact storage capacity and protective coating surface area for cylinders, cones, spheres, tori, and prisms.

---

## Python Sister Package: `shape-calc`

`EHXTREAM_CALC` is cross-referenced with its Python sister package **[`shape-calc`](https://github.com/Ethan-da-Tech-Wizard/shape-calc)**:
- **`shape-calc` (Python)**: Object-oriented shape classes (`Square`, `Rectangle`, `Circle`) for Python scripts, CLI workflows, and educational geometry.
- **`EHXTREAM_CALC` (JavaScript / Web Component)**: Embedded browser component and high-performance JS math engine featuring custom n-gon Shoelace formulas, polygon centroids, Heron's formula, and 3D solids.

| Feature | `EHXTREAM_CALC` (JS) | `shape-calc` (Python) |
| --- | --- | --- |
| **Runtime** | Browser Web Component & Node.js | Python 3.10+ Standard Library |
| **Custom 2D Polygons** | Shoelace `polygon_area(vertices)` | `Square`, `Rectangle` OOP |
| **Polygon Centroid** | Exact `[cx, cy]` Gauss formula | In development |
| **Triangle Solver** | `heron_area`, `triangle_angles` | Triangle subclasses |
| **Regular n-gons** | `regular_polygon_area`, `apothem` | Planned |
| **3D Solids** | Sphere, Cylinder, Cone, Torus, Prism | Planned |
| **UI** | Interactive Canvas/SVG Web Component | Terminal CLI / REPL |

---

## Geometry Function Reference

| Function | Syntax | Description | Example |
| --- | --- | --- | --- |
| `polygon_area` | `polygon_area(vertices)` | Shoelace formula exact area for 2D coordinate vertices | `polygon_area([[0,0],[4,0],[4,3],[0,3]])` |
| `polygon_perimeter` | `polygon_perimeter(vertices)` | Boundary perimeter length for 2D coordinate vertices | `polygon_perimeter([[0,0],[4,0],[4,3],[0,3]])` |
| `polygon_centroid` | `polygon_centroid(vertices)` | Center of mass coordinates `[cx, cy]` | `polygon_centroid([[0,0],[4,0],[4,3],[0,3]])` |
| `heron_area` | `heron_area(a, b, c)` | Triangle area from 3 side lengths (Kahan stable) | `heron_area(3, 4, 5)` |
| `triangle_angles` | `triangle_angles(a, b, c)` | Internal angles `[A, B, C]` in active unit (deg/rad) | `triangle_angles(3, 4, 5)` |
| `regular_polygon_area` | `regular_polygon_area(n, s)` | Area of regular n-gon with side length s | `regular_polygon_area(6, 4)` |
| `regular_polygon_apothem`| `regular_polygon_apothem(n, s)`| Apothem (inradius) of regular n-gon | `regular_polygon_apothem(6, 4)` |
| `solid_volume` | `solid_volume(type, ...params)`| Volume for sphere, cylinder, cone, torus, prism | `solid_volume(sphere, 3)` |
| `solid_surface_area` | `solid_surface_area(type, ...params)`| Total surface area for 3D solids | `solid_surface_area(sphere, 3)` |

---

## Start here

- [engine.js](engine.js) — Source module for engine; defines `shape`, `matrix`, `vector`, `map`, `zip`, `product`, `elimination` and 26 more symbols.
- [calculator.js](calculator.js) — Source module for calculator; defines `ExtremeCalculator`, `using`, `field`, `icon`, `on`, `step`.
- [examples/embed.html](examples/embed.html) — Browser document: Embed Extreme; provides page structure and may include inline styles or application logic.

The following commands are taken from this project’s source/configuration. Install its prerequisites first.

```sh
npm start
# Run the engine checks separately:
npm test
# Produce the standalone build:
npm run build
```

[Detailed setup, usage, and development notes](PROJECT_NOTES.md) preserve the previous project documentation.

## Repository layout

| Path | Role |
| --- | --- |
| [dist/](dist/) | Generated distributable artifacts (4 tracked entries). |
| [docs/](docs/) | Project documentation, decisions, and reference material (5 tracked entries). |
| [examples/](examples/) | Usage examples and demonstration inputs (1 tracked entries). |
| [scripts/](scripts/) | Build, launch, maintenance, and verification commands (2 tracked entries). |
| [verification/](verification/) | Recorded verification evidence and supporting checks (1 tracked entries). |

## Scope and current limits

Node 20+ is used for development. The calculator has no runtime package dependencies.

## License

Original project code retains **MIT** terms in [LICENSE](LICENSE). Third-party libraries, media, data, models, and tools retain their own terms. See the [license review](docs/LICENSE_REVIEW.md) and [dependency inventory](docs/DEPENDENCIES.csv).
