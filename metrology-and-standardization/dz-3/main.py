"""
Расчёт размерной цепи механизма толкателя (Приложение 3), вариант 1.

A1 = 150 (закон Симпсона), A2 = 20 (Симпсона), A3 = 100 (нормальный),
A4 = 100 (нормальный), A5 = 120 (равновероятный), α = 30°,
AΔ с отклонениями (0; +0,1), процент риска 4,5 %.
Прямая задача стандартным способом: максимум-минимум и вероятностный метод.
Размеры в мм.
"""

import math
from itertools import product

ALPHA = math.radians(30)
# (имя, номинал, ξ, λ'²)
LINKS = [
    ("A1", 150, +1, 1 / 6),
    ("A2", 20, +1, 1 / 6),
    ("A3", 100, math.cos(ALPHA), 1 / 9),
    ("A4", 100, -1, 1 / 9),
    ("A5", 120, -1, 1 / 3),
]
T_D, DELTA_0 = 0.1, 0.05          # допуск и середина поля замыкающего звена
T_RISK = 2.0                  # P = 4,5 %


def nominal():
    a_d = sum(xi * a for _, a, xi, _ in LINKS)
    print(f"AΔ = 150 + 20 + 100·cos30° − 100 − 120 = {a_d:.5f} мм")
    return a_d


def deviations(tol, c0):
    """Предельные отклонения составляющих звеньев."""
    limits = []
    for (name, _, _, _), t, c in zip(LINKS, tol, c0, strict=True):
        b, h = c + t / 2, c - t / 2
        limits.append((h, b))
        print(f"    {name}: T = {t:.4f}, Δ₀ = {c:+.4f}, ΔВ = {b:+.4f}, ΔН = {h:+.4f}")
    return limits


def ra40(limit):
    """Фрагмент ряда Ra40 по ГОСТ 6636-69 для этого варианта, мм."""
    series = (0.016, 0.017, 0.018, 0.019, 0.020, 0.021, 0.022, 0.024, 0.025, 0.026, 0.028, 0.030,
              0.032, 0.034, 0.036, 0.038, 0.040, 0.042, 0.045, 0.048,
              0.050, 0.053, 0.056, 0.060, 0.063)
    if not series[0] <= limit <= series[-1]:
        raise ValueError("Нужен другой участок ряда Ra40")
    return max(t for t in series if t <= limit)


def solve(tol, title):
    print(title)
    # середины: A1 охватываемый (−T/2), A2, A3, A4 - прочие (0), A5 - из (3.2)
    c0 = [-tol[0] / 2, 0.0, 0.0, 0.0]
    rest = sum(xi * c for (_, _, xi, _), c in zip(LINKS, c0))
    c5 = (DELTA_0 - rest) / LINKS[4][2]
    c0.append(c5)
    print(f"    Δ₀₅ = ({DELTA_0} − ({rest:+.4f})) / (−1) = {c5:+.4f}")
    assert all(ra40(t) == t for t in tol)
    assert math.isclose(sum(row[2] * c for row, c in zip(LINKS, c0)), DELTA_0)
    return deviations(tol, c0)


def main():
    assert math.isclose(nominal(), 50 * (math.sqrt(3) - 1))
    s_xi = sum(abs(xi) for _, _, xi, _ in LINKS)
    t_avg = T_D / s_xi
    print(f"максимум-минимум: Σ|ξ| = {s_xi:.3f}, Tср = {t_avg:.5f}")
    tol = [0.025, 0.016, 0.020, 0.020]
    t5 = T_D - sum(abs(xi) * t for (_, _, xi, _), t in zip(LINKS, tol))
    tol.append(ra40(t5))
    print(f"    T5 из (3.6) = {t5:.5f} -> {tol[-1]}")
    t_sum = sum(abs(xi) * t for (_, _, xi, _), t in zip(LINKS, tol))
    print(f"    проверка Tрасч = {t_sum:.5f}")
    limits = solve(tol, "  отклонения (максимум-минимум):")
    # Независимая проверка на всех 32 сочетаниях отклонений пяти звеньев.
    values = [d1 + d2 + math.cos(ALPHA) * d3 - d4 - d5
              for d1, d2, d3, d4, d5 in product(*limits)]
    lo, up = min(values), max(values)
    assert 0 <= lo < up <= T_D
    assert math.isclose(up - lo, t_sum) and math.isclose((lo + up) / 2, DELTA_0)
    print(f"    границы ({len(values)} сочетания): {lo:+.5f} ... {up:+.5f}")

    s_l = sum(xi ** 2 * lam for _, _, xi, lam in LINKS)
    t_avg = T_D / (T_RISK * math.sqrt(s_l))
    print(f"теоретико-вероятностный метод: Σξ²(λ′)² = {s_l:.5f}, Tср = {t_avg:.5f}")
    tol = [0.06, 0.04, 0.05, 0.05]
    part = sum(xi ** 2 * lam * t ** 2 for (_, _, xi, lam), t in zip(LINKS, tol))
    t5 = math.sqrt(((T_D / T_RISK) ** 2 - part) / LINKS[4][3])
    tol.append(ra40(t5))
    print(f"    Σ(первые 4) = {part:.8f}, T5 из (3.15) = {t5:.5f} -> {tol[-1]}")
    check = T_RISK * math.sqrt(sum(xi ** 2 * lam * t ** 2
                                   for (_, _, xi, lam), t in zip(LINKS, tol)))
    # Проверка через дисперсии треугольного, нормального и равномерного законов.
    t1, t2, t3, t4, t5 = tol
    variance = (t1**2 + t2**2) / 24 + (0.75 * t3**2 + t4**2) / 36 + t5**2 / 12
    assert math.isclose(check, 2 * T_RISK * math.sqrt(variance))
    # Для проверки беру более строгую границу из указанных в § 3.5 УМП (5–10 %).
    assert 0.95 * T_D <= check <= T_D
    print(f"    проверка Tрасч = {check:.5f} ({(T_D - check) / T_D * 100:.2f} % меньше)")
    solve(tol, "  отклонения (теоретико-вероятностный метод):")
    lo, up = DELTA_0 - check / 2, DELTA_0 + check / 2
    assert 0 <= lo < up <= T_D
    print(f"    границы замыкающего звена: {lo:+.5f} ... {up:+.5f}")


if __name__ == "__main__":
    main()
