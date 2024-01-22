def get_ableitung_n(n):
    a_1 = n**2 - n
    a_2 = 2 * n
    a_3 = 1

    result = f"$\nf^(({n})) (x) = {a_1} e^x + {a_2} x e^x + x^2 e^x \n$\n"
    dazwischen = "Aus der Produktregel (16.7) folgt\n"
    rechenweg = f"$\nf(({n+1})) (x) = {a_1} e^x + {a_2} e^x + {a_2} x e^x + 2 x e^x + x^2 e^x\n$\n"
    dazwischen2 = "Damit ergibt sich die nächste Ableitung\n"
    return result + dazwischen + rechenweg + dazwischen2

def get_first_n(n):
    result = ""
    for i in range(n):
        i += 1
        result += get_ableitung_n(i)
    return result

anfang = "Nun aber los\n"
ende = "#align(center, text(size: 30pt)[trivial])"

print(anfang + get_first_n(25000) + ende)
