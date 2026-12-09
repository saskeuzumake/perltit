#!/usr/bin/env perl
# Глава 9. Пример 1: чтение файла с обработкой ошибок
use strict;
use warnings;
use utf8;
use File::Temp qw(tempfile);
binmode STDOUT, ":encoding(UTF-8)";

# создаём временный файл, чтобы пример был самодостаточным
my ($tmp, $file) = tempfile(SUFFIX => ".txt", UNLINK => 1);
print $tmp "первая строка\nвторая строка\nтретья\n";
close($tmp);

open(my $fh, "< :encoding(UTF-8)", $file)
    or die "Не могу открыть '$file': $!";

my $lines = 0;
my $chars = 0;
while (my $line = <$fh>) {
    $lines++;
    chomp $line;
    $chars += length $line;
}
close($fh) or die "Не могу закрыть '$file': $!";

print "Строк: $lines, символов: $chars\n";
