#!/usr/bin/env perl
# Глава 8. Решение задачи 8.4: форматирование даты
use strict;
use warnings;

my @dates = ("2024-03-15", "not a date", "1999-12-31");
for my $d (@dates) {
    (my $out = $d) =~ s/^(\d{4})-(\d{2})-(\d{2})$/$3.$2.$1/;
    print "$d -> $out\n";
}
