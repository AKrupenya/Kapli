# -*- coding: utf-8 -*-
"""Генератор персональных ссылок для продажи.

    python3 gen_links.py 20          — 20 ссылок с кодами
    python3 gen_links.py 20 myname    — префикс имён покупателей

Код попадает в ссылку как ?p=код. Он не уходит на сервер: это метка в URL,
по которой календарь пишет прогресс в отдельный ключ localStorage.
"""
import random, string, sys

BASE = "https://<твой_юзер>.github.io/kapli/"   # поменяй на свой адрес


def code(n=6):
    alphabet = "abcdefghjkmnpqrstuvwxyz23456789"   # без похожих символов (0/o, 1/l/i)
    return "".join(random.choice(alphabet) for _ in range(n))


def main():
    count = int(sys.argv[1]) if len(sys.argv) > 1 else 10
    prefix = sys.argv[2] if len(sys.argv) > 2 else ""
    for i in range(1, count + 1):
        name = ("%s-%d" % (prefix, i)) if prefix else str(i)
        print("%s\t%s?p=%s" % (name, BASE, code()))


if __name__ == "__main__":
    main()
