#!/usr/bin/env perl
# Глава 6. Пример 5: автовивификация
use strict;
use warnings;

my %h;
push @{ $h{animals} }, "cat";
push @{ $h{animals} }, "dog";
$h{meta}{count} = 2;

print "Животные: @{ $h{animals} }\n";
print "Количество: $h{meta}{count}\n";
print "ref: ", ref($h{animals}), " / ", ref($h{meta}), "\n";
