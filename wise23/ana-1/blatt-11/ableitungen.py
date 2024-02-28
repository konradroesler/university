def get_ableitung_n(n):
    a_1 = n**2 - n
    a_2 = 2 * n
    a_3 = 1

    result = f"$\nf^(({n})) (x) = {a_1} e^x + {a_2} x e^x + x^2 e^x \n$\n"
    return result

def get_first_n(n):
    result = ""
    for i in range(n):
        i += 1
        result += get_ableitung_n(i)
    return result

print(get_first_n(2024))
