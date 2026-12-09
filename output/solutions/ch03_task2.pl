#!/usr/bin/env perl
# Глава 3. Решение задачи 3.2: срез хеша
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

my %grades = ("Анна" => 5, "Борис" => 4, "Вера" => 5, "Глеб" => 3);
my @chosen = @grades{"Анна", "Вера"};
my $avg = ($chosen[0] + $chosen[1]) / @chosen;

print "Оценки: @chosen\n";
printf "Среднее: %.2f\n", $avg;
