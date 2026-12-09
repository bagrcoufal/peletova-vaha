"""Export named OpenSCAD components to one glTF Binary (GLB) assembly."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
import struct
import subprocess
from tempfile import TemporaryDirectory

DIRECTORY = Path(__file__).resolve().parent
MODEL = DIRECTORY / "peletova-vaha-sestava.scad"

PARTS = {
    "base": "Dno",
    "tail": "Výstupní nátrubek",
    "chute": "Vnitřní svod",
    "chute_clips": "Tři příchytky svodu",
    "bowl": "Vážicí miska",
    "rotor": "Otočný kotouč",
    "magnet": "Magnet Ø10 × 2",
    "dog": "Spojka unašeče",
    "carrier": "Nosník a středový sloup",
    "servo_bridge": "Příčka serva",
    "saddle": "Držák tenzometru",
    "hall_holders": "Držáky Hallových snímačů",
    "hall_chips": "Hallovy snímače 3144",
    "hall_leads": "Vývody Hallových snímačů",
    "wires": "Trasy kabelů",
    "load_cell": "Tenzometr 75 mm",
    "shaft_bearings": "Hřídel, ložiskové kroužky a podložky",
    "bearing_seals": "Těsnění 688-2RS",
    "servo": "Servo MG90S",
    "horn": "Ramínko serva",
    "shell_low": "Spodní plášť",
    "shell_high": "Horní plášť",
    "hardware_inner": "Tyče M4, matice a vnitřní šrouby",
    "hardware_outer": "Tyče M5, matice a šrouby výsypu",
    "lid": "Horní víko",
    "wedge_low": "Dolní klín nátrubku",
    "wedge_high": "Horní klín nátrubku",
    "clamps": "Objímky a středicí prstence",
    "clamp_screws": "Šrouby objímek",
    "hose_clamp": "Hadicová spona",
    "panel_box": "Rozpracovaný box",
    "panel_boards": "LCD deska, pájivé pole a můstky",
    "panel_display": "LCD zobrazovač",
    "panel_controls": "Tlačítka, Nano, HX711 a konektory",
    "panel_usb": "USB-C zásuvka",
}


def export_part(part, directory, detail):
    stl = directory / f"{part}.stl"
    process = subprocess.run(
        ["openscad", "--hardwarnings", "--export-format", "binstl",
         "-D", f'export_group="{part}"', "-D", f"$fn={detail}",
         "-o", str(stl), str(MODEL)],
        capture_output=True, text=True,
    )
    if process.returncode:
        raise RuntimeError(f"{part}: {process.stderr}")
    data = stl.read_bytes()
    triangles = struct.unpack_from("<I", data, 80)[0]
    assert triangles and len(data) == 84 + 50 * triangles, part
    vertices = {}
    indices = []
    for facet in struct.iter_unpack("<12fH", data[84:]):
        face = []
        for i in (3, 6, 9):
            x, y, z = facet[i:i+3]
            # OpenSCAD has Z up and millimetres. glTF uses Y up and metres.
            point = (round(x / 1000, 7), round(z / 1000, 7), round(-y / 1000, 7))
            face.append(vertices.setdefault(point, len(vertices)))
        if len(set(face)) == 3:
            indices.extend(face)
    return list(vertices), indices


def align(data, padding=b"\0"):
    return data + padding * (-len(data) % 4)


def srgb_linear(value):
    return value / 12.92 if value <= 0.04045 else ((value + 0.055) / 1.055) ** 2.4


def write_glb(path, results, colors):
    document = {
        "asset": {"version": "2.0", "generator": "OpenSCAD assembly"},
        "scene": 0, "scenes": [{"name": "Peletová váha", "nodes": [0]}],
        "nodes": [{"name": "Peletová váha", "children": list(range(1, len(PARTS)+1))}],
        "meshes": [], "materials": [], "buffers": [],
        "bufferViews": [], "accessors": [],
    }
    binary = bytearray()

    def accessor(data, target, shape, count, component, minimum=None, maximum=None):
        view = len(document["bufferViews"])
        document["bufferViews"].append({
            "buffer": 0, "byteOffset": len(binary), "byteLength": len(data), "target": target,
        })
        binary.extend(align(data))
        index = len(document["accessors"])
        meta = {"bufferView": view, "componentType": component, "count": count, "type": shape}
        if minimum is not None:
            meta.update(min=minimum, max=maximum)
        document["accessors"].append(meta)
        return index

    for number, (part, (points, indices)) in enumerate(results.items()):
        bounds = list(zip(*points))
        position = accessor(
            b"".join(struct.pack("<3f", *point) for point in points),
            34962, "VEC3", len(points), 5126, list(map(min, bounds)), list(map(max, bounds)),
        )
        index = accessor(
            struct.pack(f"<{len(indices)}I", *indices),
            34963, "SCALAR", len(indices), 5125,
        )
        color = colors[part]
        rgb = [srgb_linear(int(color[i:i+2],16) / 255) for i in (1,3,5)]
        document["materials"].append({
            "name": PARTS[part], "doubleSided": True,
            "pbrMetallicRoughness": {"baseColorFactor": [*rgb, 1], "metallicFactor": 0, "roughnessFactor": 0.8},
        })
        document["meshes"].append({"name": PARTS[part], "primitives": [{
            "attributes": {"POSITION": position}, "indices": index, "material": number,
        }]})
        document["nodes"].append({"name": PARTS[part], "mesh": number, "extras": {"component": part}})
    document["buffers"].append({"byteLength": len(binary)})
    metadata = align(json.dumps(document, ensure_ascii=False, separators=(",", ":")).encode(), b" ")
    path.write_bytes(b"".join([
        struct.pack("<4sII", b"glTF", 2, 28+len(metadata)+len(binary)),
        struct.pack("<I4s", len(metadata), b"JSON"), metadata,
        struct.pack("<I4s", len(binary), b"BIN\0"), binary,
    ]))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--detail", type=int, default=48)
    parser.add_argument("--output", type=Path, default=DIRECTORY / "peletova-vaha-sestava.glb")
    args = parser.parse_args()
    import re
    colors = dict(re.findall(r'component\("([a-z_]+)","(#[0-9a-f]{6})"', MODEL.read_text()))
    assert set(colors) == set(PARTS), (colors.keys(), PARTS.keys())
    with TemporaryDirectory() as isolated, ThreadPoolExecutor(max_workers=5) as pool:
        futures = {part: pool.submit(export_part,part,Path(isolated),args.detail) for part in PARTS}
        results = {part: job.result() for part,job in futures.items()}
    write_glb(args.output,results,colors)
    print(f"{len(results)} skupin, {args.output.stat().st_size} B")


if __name__ == "__main__":
    main()
