#!/usr/bin/env perl
# Глава 1. Решение задачи 1.4: фильтр чётных чисел
use strict;
use warnings;

my @even = grep { $_ % 2 == 0 } 1 .. 20;
print join(", ", @even), "\n";
