#!/usr/bin/env perl
# Глава 3. Пример 1: скаляры и контекст
use strict;
use warnings;

my @numbers = (10, 20, 30);

my $count = @numbers;          # скалярный контекст: длина
my @copy  = @numbers;          # списковый контекст: копия

print "Элементов: $count\n";
print "Копия: @copy\n";
print "Последний: $numbers[-1]\n";
