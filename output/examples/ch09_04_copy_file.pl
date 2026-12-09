#!/usr/bin/env perl
# Глава 9. Пример 4: двоичное копирование
use strict;
use warnings;

my ($src, $dst) = @ARGV;
$src //= $0;             # по умолчанию копируем сам скрипт
$dst //= "copy.out";

open(my $in,  "< :raw :bytes", $src) or die "Не могу открыть $src: $!";
open(my $out, "> :raw :bytes", $dst) or die "Не могу открыть $dst: $!";

my $buf;
while (read($in, $buf, 65536)) {
    print $out $buf or die "Ошибка записи в $dst: $!";
}
close($in)  or die "Ошибка закрытия $src: $!";
close($out) or die "Ошибка закрытия $dst: $!";

print "Скопировано: $src -> $dst\n";
