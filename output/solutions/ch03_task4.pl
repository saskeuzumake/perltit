#!/usr/bin/env perl
# Глава 3. Решение задачи 3.4: обмен значений через срез
use strict;
use warnings;

my @a = (1, 2, 3, 4, 5);
@a[0, -1] = @a[-1, 0];
print "@a\n";   # 5 2 3 4 1
