#!/usr/bin/env perl
# Глава 11. Решение задачи 11.1: пакет-счётчик
use strict;
use warnings;

package Counter;
our $n = 0;
sub inc   { $n++ }
sub reset { $n = 0 }
sub value { $n }

package main;
Counter::inc();
Counter::inc();
print Counter::value(), "\n";   # 2
Counter::reset();
print Counter::value(), "\n";   # 0
