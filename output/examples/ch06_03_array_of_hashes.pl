#!/usr/bin/env perl
# Глава 6. Пример 3: массив хешей (записи)
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

my @people = (
    { name => "Анна",  age => 30 },
    { name => "Борис", age => 41 },
    { name => "Вера",  age => 25 },
);

for my $p (@people) {
    printf "%-8s %3d\n", $p->{name}, $p->{age};
}

my @sorted = sort { $a->{age} <=> $b->{age} } @people;
print "Самый младший: $sorted[0]{name}\n";
