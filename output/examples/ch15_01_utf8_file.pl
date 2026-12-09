#!/usr/bin/env perl
# Глава 15. Пример 1: чтение UTF-8-файла
use strict;
use warnings;
use utf8;
use File::Temp qw(tempfile);
binmode STDOUT, ':encoding(UTF-8)';

my ($seed, $path) = tempfile(UNLINK => 1);
binmode $seed, ':encoding(UTF-8)' or die $!;
print {$seed} "ёж\nПривет\n" or die $!;
close($seed) or die $!;

open(my $fh, '<:encoding(UTF-8)', $path)
    or die "Не могу открыть $path: $!";
my ($lines, $chars) = (0, 0);
while (defined(my $line = <$fh>)) {
    $lines++;
    $chars += length $line;
}
close($fh) or die "Ошибка закрытия: $!";
print "Строк: $lines; кодовых точек: $chars\n";
