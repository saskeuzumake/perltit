#!/usr/bin/env perl
# Глава 7. Решение задачи 7.5: топ-N по полю
use strict;
use warnings;

my @players = (
    { name => "A", score => 50 },
    { name => "B", score => 90 },
    { name => "C", score => 70 },
    { name => "D", score => 80 },
);

my @sorted = sort { $b->{score} <=> $a->{score} } @players;
for my $p (@sorted[0 .. 2]) {
    print "$p->{name}: $p->{score}\n";
}
