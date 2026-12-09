#!/usr/bin/env perl
# Глава 1. Пример 3: чтение файла построчно
use strict;
use warnings;

my $file = "input.txt";
open my $in, "<", $file or die "Не могу открыть $file: $!";

my $line_no = 0;
while (my $line = <$in>) {
    $line_no++;
    chomp $line;
    print "$line_no: $line\n";
}
close $in or die "Ошибка закрытия: $!";
