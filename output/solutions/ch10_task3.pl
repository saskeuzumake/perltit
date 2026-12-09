#!/usr/bin/env perl
# Глава 10. Решение задачи 10.3: подсчёт строк и символов
use strict;
use warnings;

# если файл не передан, читаем STDIN; для демонстрации подставим DATA
if (!@ARGV) {
    *ARGV = *DATA;
}

while (<>) {
    chomp;
    printf "%3d %3d %s\n", $., length($_), $_;
}

__DATA__
первая строка
вторая
третья строка подлиннее
