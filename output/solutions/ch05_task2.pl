#!/usr/bin/env perl
# Глава 5. Решение задачи 5.2: счётчик с state
use strict;
use warnings;
use feature 'state';

sub next_id {
    state $id = 99;
    return ++$id;
}

print next_id(), " ", next_id(), " ", next_id(), "\n";   # 100 101 102
