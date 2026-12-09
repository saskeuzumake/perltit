#!/usr/bin/env perl
# Глава 6. Решение задачи 6.3: сортировка записей
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

my @players = (
    { name => "Аня",  score => 90 },
    { name => "Боря", score => 75 },
    { name => "Вера", score => 95 },
);
my @sorted = sort { $b->{score} <=> $a->{score} } @players;
printf "%s: %d\n", $_->{name}, $_->{score} for @sorted;
