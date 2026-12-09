#!/usr/bin/env perl
# Глава 9. Пример 3: обход каталога
use strict;
use warnings;

my $dir = ".";
opendir(my $dh, $dir) or die "Не могу открыть '$dir': $!";
my @files = grep { -f "$dir/$_" } readdir($dh);
closedir($dh);

@files = sort @files;
print "Файлов: ", scalar @files, "\n";
print "  $_\n" for @files;
