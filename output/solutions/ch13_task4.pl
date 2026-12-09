#!/usr/bin/env perl
# Глава 13. Решение задачи 13.4: = или =~
use strict;
use warnings;

my $log = "line: error 42";
my $ok = $log =~ /error/;
print $ok ? "ошибка найдена\n" : "ошибок нет\n";
