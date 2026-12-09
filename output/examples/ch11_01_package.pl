#!/usr/bin/env perl
# Глава 11. Пример 1: пакет и полные имена
use strict;
use warnings;

package Counter;
our $count = 0;
sub inc { $count++ }

package main;
Counter::inc();
Counter::inc();
print "count = $Counter::count\n";   # 2

my $x = 10;
print "lexical не видна как \$::x\n" unless defined $::x;
print "локальная x = $x\n";
