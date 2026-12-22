"""
ДЗ-2. Анализ точных сопряжений. Вариант 1-А (схема А).

d1 = 3,6h6; d2 = 4js8; d3 = 4 L5-js5; d4 = 4,5 E9-m5; d5 = 4,5 H6-m5;
L = 46, l1 = 6, l2 = 22, l3 = 38 (мм).

Скрипт считает все посадки по порядку из УМП (п. 2.4) и рисует картинки
для отчёта: эскиз узла, схемы полей допусков и эскиз вала (SVG).
Отклонения - в мкм, размеры на эскизах - в мм.
"""

import math
from pathlib import Path

HERE = Path(__file__).parent

# Табл. 2.3 и 2.5 УМП, интервал св. 3 до 6 мм
IT = {5: 5, 6: 8, 8: 18, 9: 30}
IT12 = {6: 120, 22: 210, 38: 250, 46: 250}   # св.3-6, 18-30, 30-50 мм
L5_EI = -5                                   # табл. 2.7, d = 4 мм, класс 5

RZ_RA = [(0.05, 0.01), (0.1, 0.02), (0.2, 0.04), (0.4, 0.08), (0.8, 0.16),
         (1.6, 0.32), (3.2, 0.63), (6.3, 1.25), (10, 2.5), (20, 5), (40, 10)]
FORM = [0.1, 0.12, 0.16, 0.2, 0.25, 0.3, 0.4, 0.5, 0.6, 0.8, 1.0, 1.2, 1.6, 2.0]


def laplace(z):
    """Интегральная функция Ф(z) (табл. 2.9)."""
    return 0.5 * math.erf(z / math.sqrt(2))


def pick_le(values, limit):
    """Наибольшее предпочтительное значение, не превышающее limit."""
    return max(v for v in values if v <= limit + 1e-9)


def rz_ra(*limits):
    rz = pick_le([p[0] for p in RZ_RA], min(limits))
    return rz, dict(RZ_RA)[rz]


def fit(name, hole, shaft):
    es_h, ei_h = hole        # ES, EI
    es_s, ei_s = shaft       # es, ei
    td_h = es_h - ei_h
    td_s = es_s - ei_s
    smax = es_h - ei_s
    smin = ei_h - es_s
    sm = (smax + smin) / 2
    ts = smax - smin
    tsp = math.sqrt(td_h ** 2 + td_s ** 2)
    half = round(tsp / 2, 1)
    r = dict(name=name, ES=es_h, EI=ei_h, es=es_s, ei=ei_s, TD=td_h, Td=td_s,
             Smax=smax, Smin=smin, Sm=sm, TS=ts, TSp=tsp, half=half,
             Spmax=sm + half, Spmin=sm - half)
    if smin < 0 < smax:
        z = 6 * abs(sm) / tsp
        f = round(laplace(round(z, 2)), 5)   # как по табл. 2.9
        big, small = 0.5 + f, 0.5 - f
        r.update(z=z, F=f,
                 PS=big if sm > 0 else small,
                 PN=small if sm > 0 else big)
    return r


def calc():
    fits = {
        "d3": fit("∅4 L5-js5", (0, L5_EI), (IT[5] / 2, -IT[5] / 2)),
        "d4": fit("∅4,5 E9-m5", (20 + IT[9], 20), (4 + IT[5], 4)),
        "d5": fit("∅4,5 H6-m5", (IT[6], 0), (4 + IT[5], 4)),
    }
    # круглость цапфы под ПК класса 5: T0 <= Td/8
    t0 = pick_le(FORM, fits["d3"]["Td"] / 8)
    rough = {
        "d1": rz_ra(0.3 * IT[6]),
        "d2": rz_ra(0.3 * IT[8]),
        "d3": rz_ra(0.3 * IT[5], 0.4 * t0),
        "m5": rz_ra(0.3 * IT[5]),
        "E9": rz_ra(0.3 * IT[9]),
        "H6": rz_ra(0.3 * IT[6]),
    }
    return fits, t0, rough


def report(fits, t0, rough):
    print("Точные размеры вала:")
    print(f"  d1 ∅3,6h6: es = 0, ei = -{IT[6]}, Td = {IT[6]} мкм")
    print(f"  d2 ∅4js8: es = +{IT[8] / 2:g}, ei = -{IT[8] / 2:g}, Td = {IT[8]} мкм")
    for key, f in fits.items():
        print(f"{key} {f['name']}:")
        print(f"  отверстие ES = {f['ES']:+g}, EI = {f['EI']:+g}, TD = {f['TD']:g}")
        print(f"  вал       es = {f['es']:+g}, ei = {f['ei']:+g}, Td = {f['Td']:g}")
        print(f"  Smax = {f['Smax']:+g}, Smin = {f['Smin']:+g}, Sm = {f['Sm']:+g}, "
              f"TS = {f['TS']:g}")
        print(f"  TSp = {f['TSp']:.3f}, 0,5TSp = {f['TSp'] / 2:.3f} ≈ {f['half']}, "
              f"Spmax = {f['Spmax']:+.1f}, Spmin = {f['Spmin']:+.1f}")
        if "z" in f:
            print(f"  z = {f['z']:.3f}, Ф(z) = {f['F']:.5f}, "
                  f"PS = {f['PS']:.5f}, PN = {f['PN']:.5f}")
    print(f"Круглость цапфы d3: Td/8 = {fits['d3']['Td'] / 8} -> T0 = {t0} мкм")
    for k, (rz, ra) in rough.items():
        print(f"  шероховатость {k}: Rz = {rz}, Ra = {ra} мкм")
    print("Свободные размеры (12-й квалитет):")
    for size, it in IT12.items():
        if size == 46:   # габарит вала - как размер вала h12
            print(f"  {size} мм: IT12 = {it} мкм, h12: 0 / −{it / 1000:.2f} мм")
        else:
            print(f"  {size} мм: IT12 = {it} мкм, ±{it / 2000:.3f} мм")


# ---------------- картинки ----------------

def sign(v):
    """Отклонение со знаком и десятичной запятой: +2,5 / −5 / 0."""
    if v == 0:
        return "0"
    return f"{v:+g}".replace("-", "−").replace(".", ",")


def svg(width, height, body):
    return (f'<svg xmlns="http://www.w3.org/2000/svg" width="{width}mm" '
            f'height="{height}mm" viewBox="0 0 {width} {height}" '
            f'font-family="Libertinus Serif, serif">\n{body}\n</svg>\n')


def text(x, y, s, size=3.6, anchor="middle", italic=False, rotate=None):
    style = ' font-style="italic"' if italic else ""
    rot = f' transform="rotate({rotate} {x} {y})"' if rotate else ""
    return (f'<text x="{x:.2f}" y="{y:.2f}" font-size="{size}" '
            f'text-anchor="{anchor}"{style}{rot}>{s}</text>')


def line(x1, y1, x2, y2, w=0.3, dash=None):
    d = f' stroke-dasharray="{dash}"' if dash else ""
    return (f'<line x1="{x1:.2f}" y1="{y1:.2f}" x2="{x2:.2f}" y2="{y2:.2f}" '
            f'stroke="black" stroke-width="{w}"{d}/>')


def rect(x, y, w, h, sw=0.4, fill="none"):
    return (f'<rect x="{x:.2f}" y="{y:.2f}" width="{w:.2f}" height="{h:.2f}" '
            f'fill="{fill}" stroke="black" stroke-width="{sw}"/>')


def arrow_dim(x1, x2, y, label, size=3.0):
    """Горизонтальный размер со стрелками и подписью над линией."""
    a = 1.4
    body = [line(x1, y, x2, y, 0.25),
            f'<path d="M{x1},{y} l{a},{-a / 3} v{2 * a / 3} z" fill="black"/>',
            f'<path d="M{x2},{y} l{-a},{-a / 3} v{2 * a / 3} z" fill="black"/>',
            text((x1 + x2) / 2, y - 0.8, label, 3.6)]
    return "\n".join(body)


# Штриховка соседних деталей идёт в разные стороны.
HATCH = "<defs>" + "".join(
    f'<pattern id="{name}" width="1.6" height="1.6" patternUnits="userSpaceOnUse" '
    f'patternTransform="rotate({angle})">{line(0, 0, 0, 1.6, 0.4)}</pattern>'
    for name, angle in (("h", 45), ("g", -45))
) + "</defs>"

# Координаты вала в миллиметрах от его левого торца. М 3:1.
K = 3
L, L1, L2, L3 = 46, 6, 22, 38
B, D = 5, 13                     # УМП, табл. 2.7
LEFT = L2 - 1 - B                # втулка выступает на 1 мм
RIGHT = L - B
# Для поверхностей без заданного диаметра сохраняю пропорции схемы А.
R_COLLAR = 3.6
SHAFT = [(0, L1, 1.8), (L1, L2, 2), (L2, L3, 2.25),
         (L3, RIGHT, R_COLLAR), (RIGHT, L, 2)]


def x(a):
    return 14 + K * a


def shaft_outline(yc):
    parts = [rect(x(a), yc - r*K, (b - a)*K, 2*r*K, 0.45) for a, b, r in SHAFT]
    # Шпоночные пазы со скруглёнными концами.
    for a, b in ((1, 5), (28.5, 36.5)):
        parts.append(f'<rect x="{x(a)}" y="{yc-1.5}" width="{(b-a)*K}" height="3" '
                     'rx="1.5" fill="none" stroke="black" stroke-width="0.25"/>')
    parts.append(line(x(0)-4, yc, x(L)+4, yc, 0.2, "5 1 1 1"))
    return parts


def arrow_tip(px, py, angle):
    """Угол отсчитываю по часовой стрелке от направления вправо."""
    return f'<path transform="translate({px} {py}) rotate({angle})" d="M0,0 L-1.8,-0.5 V0.5 Z"/>'


def diameter(px, yc, d, shelf, left, right, label):
    """Диаметральный размер со стрелками и полкой над деталью."""
    r = d * K / 2
    return [line(px, yc-r, px, yc+r, 0.25),
            arrow_tip(px, yc-r, -90), arrow_tip(px, yc+r, 90),
            line(px, yc-r, px, shelf, 0.25), line(left, shelf, right, shelf, 0.25),
            text((left+right)/2, shelf-1.4, label)]


def draw_unit():
    yc = 43
    body = [HATCH, *shaft_outline(yc)]
    for sign_y in (-1, 1):
        for a in (LEFT, RIGHT):
            top, bot = sorted((yc + sign_y*2*K, yc + sign_y*D*K/2))
            body.extend([rect(x(a), top, B*K, bot-top, 0.45),
                         line(x(a), top, x(a+B), bot),
                         line(x(a), bot, x(a+B), top)])
        # Втулка начинается на 1 мм левее уступа. За колесом оставляю буртик.
        top, bot = sorted((yc + sign_y*2.25*K, yc + sign_y*R_COLLAR*K))
        body.append(rect(x(LEFT+B), top, x(27)-x(LEFT+B), bot-top, 0.45, "url(#h)"))
        points = [(27, 2.25), (27, 4.2), (33, 4.2), (33, 10), (L3, 10), (L3, 2.25)]
        shape = " ".join(f"{x(a)},{yc + sign_y*r*K}" for a, r in points)
        body.append(f'<polygon points="{shape}" stroke="black" stroke-width="0.45" fill="url(#g)"/>')
        # На венце показываю линию впадин и делительную окружность.
        for r, dash in ((9, "5 1 1 1"), (8, None)):
            yy = yc + sign_y*r*K
            body.append(line(x(33)-1, yy, x(L3)+1, yy, 0.2, dash))
    for pos, d, height, start, end, label in [
        (3, 3.6, 18, 12, 30, "∅3,6h6"),
        (10, 4, 18, 35, 53, "∅4js8"),
        (18.5, 4, 9, 57, 82, "∅4 L5-js5"),
        (24.5, 4.5, 18, 74, 101, "∅4,5 E9-m5"),
        (30, 4.5, 9, 91, 118, "∅4,5 H6-m5"),
        (43.5, 4, 9, 132, 157, "∅4 L5-js5"),
    ]:
        body.extend(diameter(x(pos), yc, d, height, start, end, label))
    body += [line(x(0), yc+5.4, x(0), 83, 0.2),
             line(x(L), yc+19.5, x(L), 83, 0.2), arrow_dim(x(0), x(L), 81, "46")]
    return svg(165, 85, "\n".join(body))


def rough_sign(px, py, ra):
    """Вершина знака лежит на образующей или на линии-выноске торца."""
    label = f"Ra {ra:g}".replace(".", ",")
    return [f'<path d="M{px-1.3},{py-2.6} L{px},{py} l2.8,-5.2 h8.5" '
            'fill="none" stroke="black" stroke-width="0.25"/>',
            text(px+2.9, py-5.9, label, 2.6, "start")]


def draw_shaft(t0, rough):
    yc = 48
    body = shaft_outline(yc)
    # Границы цапф на участке постоянного диаметра.
    for a in (LEFT, LEFT+B):
        body.append(line(x(a), yc-6, x(a), yc+6, 0.25))
    for px, d, start, end, label in [
        (30, 3.6, 4, 31, '∅3,6h6(<tspan dy="1.1" font-size="2.8">−0,008</tspan><tspan dy="-1.1">)</tspan>'),
        (58, 4, 35, 59, "∅4js8(±0,009)"),
        (76, 4, 63, 89, "∅4js5(±0,0025)"),
        (108, 4.5, 94, 122, ""),
        (151, 4, 129, 157, "∅4js5(±0,0025)"),
    ]:
        body.extend(diameter(px, yc, d, 20, start, end, label))
    body.extend([text(109, 18.6, "∅4,5m5(", 3.6, "end"),
                 text(109.2, 16.8, "+0,009", 2.7, "start"),
                 text(109.2, 19.5, "+0,004", 2.7, "start"),
                 text(118, 18.6, ")")])
    # Рамки круглости с отдельными выносками к поверхности, без связи с осью.
    for a in (LEFT, RIGHT):
        mid = x(a + B/2)
        body += [line(mid, yc+6, mid, 65, 0.25), arrow_tip(mid, yc+6, -90),
                 rect(mid-7, 65, 5, 5, 0.3), rect(mid-2, 65, 9, 5, 0.3),
                 f'<circle cx="{mid-4.5}" cy="67.5" r="1.5" fill="none" stroke="black" stroke-width="0.3"/>',
                 text(mid+2.5, 68.5, f"{t0 / 1000:.4f}".replace(".", ","), 2.7)]
    for px, r, name in [(16, 1.8, "d1"), (37, 2, "d2"), (63.6, 2, "d3"),
                        (89, 2.25, "m5"), (138.6, 2, "d3")]:
        body.extend(rough_sign(px, yc-r*K, rough[name][1]))
    # Торцы буртика. Слева упирается колесо, справа внутреннее кольцо.
    for a, side, name in [(L3, -1, "m5"), (RIGHT, 1, "d3")]:
        px = x(a)
        body += [line(px, yc-R_COLLAR*K, px, 30, 0.2),
                 line(px, 32, px+side*13, 32, 0.25),
                 arrow_tip(px, 32, 0 if side < 0 else 180)]
        body.extend(rough_sign(px-13 if side < 0 else px+1.9, 32, 2*rough[name][1]))
    # Размеры со звёздочкой — справочные, для положения подшипников.
    for a, r, last in [(0, 1.8, 111), (L1, 2, 77), (LEFT, 2, 86), (LEFT+B, 2, 86),
                       (L2, 2.25, 95), (L3, R_COLLAR, 103), (RIGHT, R_COLLAR, 86),
                       (L, 2, 111)]:
        body.append(line(x(a), yc+r*K, x(a), last+2, 0.2))
    for a, b, level, label in [(0, L1, 77, "6±0,06"), (0, LEFT, 86, "16*"),
                               (LEFT, LEFT+B, 86, "5*"), (L3, RIGHT, 86, "3*"),
                               (RIGHT, L, 86, "5*"), (0, L2, 95, "22±0,105"),
                               (0, L3, 103, "38±0,125"),
                               (0, L, 111, '46<tspan baseline-shift="sub" font-size="2.9">−0,25</tspan>')]:
        body.append(arrow_dim(x(a), x(b), level, label))
    body.extend(rough_sign(141, 9, 5))
    body.append(text(159, 7, "(√)", 3.8))
    return svg(165, 115, "\n".join(body))


def draw_fields(f, title, hole_lbl, shaft_lbl):
    """Схема полей допусков, общий масштаб 1 мкм = 1 мм."""
    lo = min(f["EI"], f["ei"], 0) - 6
    hi = max(f["ES"], f["es"], 0) + 6
    h = hi - lo + 9
    width = 90
    y0 = 7 + hi                   # нулевая линия
    y = lambda v: y0 - v
    body = [line(10, y0, width - 4, y0, 0.4),
            text(6, y0 - 1.5, "+", 3.4), text(6, y0 + 3.5, "−", 3.4),
            text(9, y0 + 1.2, "0", 3.2, "end")]
    hx, sx, bw = 30, 56, 16
    body.append(rect(hx, y(f["ES"]), bw, f["ES"] - f["EI"], 0.5, "url(#h)"))
    body.append(rect(sx, y(f["es"]), bw, f["es"] - f["ei"], 0.5))
    body.append(text(hx + bw / 2, y(f["ES"]) - 1.5, hole_lbl, 3.7, italic=True))
    body.append(text(sx + bw / 2, y(f["es"]) - 1.5, shaft_lbl, 3.7, italic=True))
    for v, x in ((f["ES"], hx - 1), (f["EI"], hx - 1)):
        if v != 0:
            body.append(text(x, y(v) + 1.2, sign(v), 3.4, "end"))
    for v, x in ((f["es"], sx + bw + 1), (f["ei"], sx + bw + 1)):
        if v != 0:
            body.append(text(x, y(v) + 1.2, sign(v), 3.4, "start"))
    body.append(text(width / 2, h - 1, title, 3.0))
    return svg(width, h, HATCH + "\n" + "\n".join(body))


def draw_shaft_fields():
    """Поля допусков точных размеров вала d1 и d2 (тот же масштаб)."""
    hi, lo = 14, -14
    h = hi - lo + 9
    y0 = 7 + hi
    y = lambda v: y0 - v
    body = [line(10, y0, 86, y0, 0.4), text(6, y0 - 1.5, "+", 3.4),
            text(6, y0 + 3.5, "−", 3.4), text(9, y0 + 1.2, "0", 3.2, "end")]
    for x, top, bot, lbl in ((26, 0, -8, "h6"), (56, 9, -9, "js8")):
        body.append(rect(x, y(top), 16, top - bot, 0.5))
        body.append(text(x + 8, y(top) - 1.5, lbl, 3.7, italic=True))
        if top != 0:
            body.append(text(x + 17, y(top) + 1.2, sign(top), 3.4, "start"))
        body.append(text(x + 17, y(bot) + 1.2, sign(bot), 3.4, "start"))
    body.append(text(48, h - 1, "∅3,6h6 и ∅4js8, мкм", 3.0))
    return svg(90, h, "\n".join(body))


def main():
    fits, t0, rough = calc()
    report(fits, t0, rough)
    fig = HERE / "fig"
    fig.mkdir(exist_ok=True)
    (fig / "unit.svg").write_text(draw_unit())
    (fig / "shaft.svg").write_text(draw_shaft(t0, rough))
    (fig / "fields_d1_d2.svg").write_text(draw_shaft_fields())
    (fig / "fields_d3.svg").write_text(draw_fields(fits["d3"], "∅4 L5-js5, мкм", "L5", "js5"))
    (fig / "fields_d4.svg").write_text(draw_fields(fits["d4"], "∅4,5 E9-m5, мкм", "E9", "m5"))
    (fig / "fields_d5.svg").write_text(draw_fields(fits["d5"], "∅4,5 H6-m5, мкм", "H6", "m5"))


if __name__ == "__main__":
    main()
