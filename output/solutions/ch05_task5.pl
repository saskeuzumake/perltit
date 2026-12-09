#!/usr/bin/env perl
# Глава 5. Решение задачи 5.5: сигнатура с проверкой
use strict;
use warnings;
use v5.36;

sub area ($width, $height = $width) {
    return $width * $height;
}

say area(5);      # 25
say area(3, 4);   # 12
