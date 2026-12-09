#!/usr/bin/env perl
# Глава 7. Решение задачи 7.1: таблица оценок
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

my %grades = (
    Анна  => [5, 4, 5, 5],
    Борис => [3, 4, 3],
    Вера  => [5, 5, 5],
);

for my $name (sort keys %grades) {
    my @g = @{ $grades{$name} };
    my $avg = 0;
    $avg += $_ for @g;
    $avg /= @g;
    my $status = $avg >= 4.5 ? "отлично"
               : $avg >= 3.5 ? "хорошо"
               : "нужно подтянуть";
    printf "%-6s %.2f  %s\n", $name, $avg, $status;
}
