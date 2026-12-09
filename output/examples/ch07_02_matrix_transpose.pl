#!/usr/bin/env perl
# Глава 7. Пример 2: матрица — транспонирование
use strict;
use warnings;

my @m = (
    [1, 2, 3],
    [4, 5, 6],
);

my @t;
for my $i (0 .. $#m) {
    for my $j (0 .. $#{ $m[$i] }) {
        $t[$j][$i] = $m[$i][$j];
    }
}

for my $row (@t) {
    print join(" ", @$row), "\n";
}
# 1 4
# 2 5
# 3 6
