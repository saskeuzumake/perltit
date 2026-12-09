#!/usr/bin/env perl
# Глава 7. Пример 1: отчёт по сотрудникам (массив хешей)
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

my @staff = (
    { name => "Анна",  dept => "IT",      salary => 120000 },
    { name => "Борис", dept => "Sales",   salary => 90000  },
    { name => "Вера",  dept => "IT",      salary => 130000 },
    { name => "Глеб",  dept => "Support", salary => 70000  },
);

my %by_dept;
for my $p (@staff) {
    push @{ $by_dept{ $p->{dept} } }, $p;
}

for my $dept (sort keys %by_dept) {
    my $total = 0;
    $total += $_->{salary} for @{ $by_dept{$dept} };
    printf "%-8s сотрудников: %d, фонд: %d\n",
        $dept, scalar @{ $by_dept{$dept} }, $total;
}
