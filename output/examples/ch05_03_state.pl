#!/usr/bin/env perl
# Глава 5. Пример 3: счётчик на state
use strict;
use warnings;
use feature 'state';

sub counter {
    state $n = 0;
    return ++$n;
}

print counter(), " ", counter(), " ", counter(), "\n";   # 1 2 3
