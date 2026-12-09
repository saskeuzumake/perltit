#!/usr/bin/env perl
# Решение задачи 2.3
use strict;
use warnings;

my $value = shift @ARGV;
print defined($value) ? "Значение: $value\n" : "Аргумент не задан\n";
